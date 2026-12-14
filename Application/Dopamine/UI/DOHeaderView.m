//
//  DOHeaderView.m
//  Dopamine
//
//  Created by tomt000 on 04/01/2024.
//

#import "DOHeaderView.h"
#import "DOThemeManager.h"

@interface DOHeaderView ()
-(void)setupWithTitleView:(UIView *)titleView subtitles:(NSArray<NSAttributedString *> *)subtitles;
@end

@implementation DOHeaderView

-(id)initWithImage:(UIImage *)image subtitles:(NSArray<NSAttributedString *> *)subtitles {
    if (self = [super init]) {
        UIImageView *logoView = [[UIImageView alloc] init];
        logoView.image = [image imageWithAlignmentRectInsets:UIEdgeInsetsMake(7, 0, -7, 0)];
        logoView.translatesAutoresizingMaskIntoConstraints = NO;

        [self setupWithTitleView:logoView subtitles:subtitles];

        if (image.size.height > 0) {
            [NSLayoutConstraint activateConstraints:@[
                [logoView.widthAnchor constraintEqualToAnchor:logoView.heightAnchor multiplier:image.size.width / image.size.height],
            ]];
        }
    }
    return self;
}

-(id)initWithTitle:(NSString *)title subtitles:(NSArray<NSAttributedString *> *)subtitles {
    if (self = [super init]) {
        UILabel *titleLabel = [[UILabel alloc] init];
        titleLabel.text = title;
        titleLabel.font = [UIFont systemFontOfSize:34 weight:UIFontWeightBold];
        titleLabel.textColor = [UIColor whiteColor];
        titleLabel.textAlignment = NSTextAlignmentLeft;
        titleLabel.numberOfLines = 1;
        titleLabel.adjustsFontSizeToFitWidth = YES;
        titleLabel.minimumScaleFactor = 0.5;
        titleLabel.translatesAutoresizingMaskIntoConstraints = NO;

        [self setupWithTitleView:titleLabel subtitles:subtitles];

        [NSLayoutConstraint activateConstraints:@[
            [titleLabel.widthAnchor constraintEqualToAnchor:self.widthAnchor],
        ]];
    }
    return self;
}

-(void)setupWithTitleView:(UIView *)titleView subtitles:(NSArray<NSAttributedString *> *)subtitles
{
    UIStackView *stackView = [[UIStackView alloc] init];
    stackView.axis = UILayoutConstraintAxisVertical;
    stackView.spacing = 2;
    stackView.translatesAutoresizingMaskIntoConstraints = NO;
    stackView.alignment = UIStackViewAlignmentLeading;

    [self addSubview:stackView];

    [NSLayoutConstraint activateConstraints:@[
        [stackView.leadingAnchor constraintEqualToAnchor:self.leadingAnchor],
        [stackView.trailingAnchor constraintEqualToAnchor:self.trailingAnchor],
        [stackView.topAnchor constraintEqualToAnchor:self.topAnchor],
        [stackView.bottomAnchor constraintEqualToAnchor:self.bottomAnchor],
    ]];

    //1 - Add the title to our stack
    [stackView addArrangedSubview:titleView];

    [NSLayoutConstraint activateConstraints:@[
        [titleView.heightAnchor constraintEqualToConstant:40],
    ]];

    //3 - Add our subtitles to our stack
    [subtitles enumerateObjectsUsingBlock:^(NSAttributedString *formatedText, NSUInteger idx, BOOL *stop) {
        UILabel *label = [[UILabel alloc] init];
        label.attributedText = formatedText;
        label.translatesAutoresizingMaskIntoConstraints = NO;
        [stackView addArrangedSubview:label];
    }];

    self.translatesAutoresizingMaskIntoConstraints = NO;

    DOTheme *theme = [[DOThemeManager sharedInstance] enabledTheme];
    if (theme.titleShadow)
    {
        self.layer.shadowColor = [UIColor blackColor].CGColor;
        self.layer.shadowOffset = CGSizeZero;
        self.layer.shadowRadius = 30;
        self.layer.shadowOpacity = 0.3;
    }
}

@end
