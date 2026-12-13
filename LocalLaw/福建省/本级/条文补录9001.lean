import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《福建省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d36fb66643926
原文节选
第二十七条（节选）　地方各级人民政府应当坚持以社会主义核心价值观为引领，坚持马克思主义同弘扬中华优秀传统文化有机结合，加强农村精神文明建设，发挥村规民约和基层社会组织作用，运用统计申报、部门监督与群众参与相结合等方式推进移风易俗，
列明手段与对应事项核对
-/
def check_08a28d5b3716_27 : Rule :=
  ⟨"地方各级人民政府应当坚持以社会主义核心价值观为引领，坚持马克思主义同弘扬中华优秀传统文化有机结合，加强农村精神文明建设，发挥村规民约和基层社会组织作用，运用", ["统计申报", "部门监督与群众参与相结合"], "方式", "推进移风易俗"⟩
theorem rule_08a28d5b3716_27 (e : Evidence) :
    review check_08a28d5b3716_27 e = .listed ↔ matched check_08a28d5b3716_27 e :=
  listed_iff check_08a28d5b3716_27 e
example : tests check_08a28d5b3716_27 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《福建省华侨历史文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db43932325326
原文节选
第二十条（节选）　在符合结构、消防安全和保护规划要求，并保持原有外观风貌和典型构件的前提下，保护责任人可以通过外部修缮、内部装饰和添加设施等方式，使不可移动的华侨历史文化遗存适应现代生产生活需要。
可选手段及所属事项核对
-/
def check_b7c73e090ffa_20 : Rule :=
  ⟨"在符合结构、消防安全和保护规划要求，并保持原有外观风貌和典型构件的前提下，保护责任人可以通过", ["外部修缮", "内部装饰和添加设施"], "方式", "使不可移动的华侨历史文化遗存适应现代生产生活需要"⟩
theorem rule_b7c73e090ffa_20 (e : Evidence) :
    review check_b7c73e090ffa_20 e = .listed ↔ matched check_b7c73e090ffa_20 e :=
  listed_iff check_b7c73e090ffa_20 e
example : tests check_b7c73e090ffa_20 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《福建省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828aac46b77
原文节选
第六条（节选）　加强宣传教育，运用报刊、广播、电视、网络等媒体普及多元化解纠纷法律知识和宣传典型案例，
列明手段与对应事项核对
-/
def check_9f21feb486e4_6 : Rule :=
  ⟨"加强宣传教育，运用", ["报刊", "广播", "电视", "网络"], "媒体", "普及多元化解纠纷法律知识和宣传典型案例"⟩
theorem rule_9f21feb486e4_6 (e : Evidence) :
    review check_9f21feb486e4_6 e = .listed ↔ matched check_9f21feb486e4_6 e :=
  listed_iff check_9f21feb486e4_6 e
example : tests check_9f21feb486e4_6 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《福建省实施《中华人民共和国农村土地承包法》若干问题的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7710537f5
原文节选
第六条（节选）　采取招标、拍卖、公开协商等方式发包荒山、荒沟、荒丘、荒滩等农村土地的发包方案，
列明手段与对应事项核对
-/
def check_7391ba17d580_6 : Rule :=
  ⟨"采取", ["招标", "拍卖", "公开协商"], "方式", "发包荒山、荒沟、荒丘、荒滩等农村土地的发包方案"⟩
theorem rule_7391ba17d580_6 (e : Evidence) :
    review check_7391ba17d580_6 e = .listed ↔ matched check_7391ba17d580_6 e :=
  listed_iff check_7391ba17d580_6 e
example : tests check_7391ba17d580_6 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《福建省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9f4a13ab9
原文节选
第三十条（节选）　地方各级人民政府和有关部门采取资金扶持、贷款贴息、经营场所扶持、社会保险补贴、税收优惠等措施，鼓励和扶持残疾人自主创业。
列明手段与对应事项核对
-/
def check_1b7ae0a399a8_30 : Rule :=
  ⟨"地方各级人民政府和有关部门采取", ["资金扶持", "贷款贴息", "经营场所扶持", "社会保险补贴", "税收优惠"], "措施", "鼓励和扶持残疾人自主创业"⟩
theorem rule_1b7ae0a399a8_30 (e : Evidence) :
    review check_1b7ae0a399a8_30 e = .listed ↔ matched check_1b7ae0a399a8_30 e :=
  listed_iff check_1b7ae0a399a8_30 e
example : tests check_1b7ae0a399a8_30 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《福建省机关效能建设工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f09b0ce84692a
原文节选
第二十一条（节选）　绩效考评可以通过第三方评价、网络评议等方式，收集了解公众意见建议，
可选手段及所属事项核对
-/
def check_711703063382_21 : Rule :=
  ⟨"绩效考评可以通过", ["第三方评价", "网络评议"], "方式", "收集了解公众意见建议"⟩
theorem rule_711703063382_21 (e : Evidence) :
    review check_711703063382_21 e = .listed ↔ matched check_711703063382_21 e :=
  listed_iff check_711703063382_21 e
example : tests check_711703063382_21 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《福建省红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018529f0d12d6c6c
原文节选
第七条（节选）　鼓励单位和个人通过捐资、捐赠、志愿服务和技术支持等方式参与红色文化遗存的保护。
列明手段与对应事项核对
-/
def check_3e274fecfd86_7 : Rule :=
  ⟨"鼓励单位和个人通过", ["捐资", "捐赠", "志愿服务和技术支持"], "方式", "参与红色文化遗存的保护"⟩
theorem rule_3e274fecfd86_7 (e : Evidence) :
    review check_3e274fecfd86_7 e = .listed ↔ matched check_3e274fecfd86_7 e :=
  listed_iff check_3e274fecfd86_7 e
example : tests check_3e274fecfd86_7 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《福建省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a43174cee011b
原文节选
第四条（节选）　本省对非物质文化遗产采取认定、记录、建档等措施予以保存；
列明手段与对应事项核对
-/
def check_a7b32e078eb1_4 : Rule :=
  ⟨"本省对非物质文化遗产采取", ["认定", "记录", "建档"], "措施", "予以保存"⟩
theorem rule_a7b32e078eb1_4 (e : Evidence) :
    review check_a7b32e078eb1_4 e = .listed ↔ matched check_a7b32e078eb1_4 e :=
  listed_iff check_a7b32e078eb1_4 e
example : tests check_a7b32e078eb1_4 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
