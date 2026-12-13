import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《中国（河北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e40fc1a3d97
原文节选
第三十六条（节选）　（四）建立健全事中事后监管机制，通过内容审查、行业自律、守信激励、黑白名单等方式实现监管全覆盖，
列明手段与对应事项核对
-/
def check_655c23a0381a_36 : Rule :=
  ⟨"（四）建立健全事中事后监管机制，通过", ["内容审查", "行业自律", "守信激励", "黑白名单"], "方式", "实现监管全覆盖"⟩
theorem rule_655c23a0381a_36 (e : Evidence) :
    review check_655c23a0381a_36 e = .listed ↔ matched check_655c23a0381a_36 e :=
  listed_iff check_655c23a0381a_36 e
example : tests check_655c23a0381a_36 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《河北省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cba2c5ded
原文节选
第十条（节选）　鼓励利用财政性资金资助的自主创新项目信息和科研基础设施向企业开放，支持企业与研究开发机构、高等院校通过合作研发、委托研发、人才引进等方式开展科技成果转化活动。
列明手段与对应事项核对
-/
def check_71bf86719977_10 : Rule :=
  ⟨"鼓励利用财政性资金资助的自主创新项目信息和科研基础设施向企业开放，支持企业与研究开发机构、高等院校通过", ["合作研发", "委托研发", "人才引进"], "方式", "开展科技成果转化活动"⟩
theorem rule_71bf86719977_10 (e : Evidence) :
    review check_71bf86719977_10 e = .listed ↔ matched check_71bf86719977_10 e :=
  listed_iff check_71bf86719977_10 e
example : tests check_71bf86719977_10 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《河北省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535edfb1349b
原文节选
第六十一条（节选）　鼓励金融机构通过绿色信贷、绿色债券、绿色基金、绿色保险等方式，加大对固体废物污染环境防治的支持力度。
列明手段与对应事项核对
-/
def check_9283ed4b6456_61 : Rule :=
  ⟨"鼓励金融机构通过", ["绿色信贷", "绿色债券", "绿色基金", "绿色保险"], "方式", "加大对固体废物污染环境防治的支持力度"⟩
theorem rule_9283ed4b6456_61 (e : Evidence) :
    review check_9283ed4b6456_61 e = .listed ↔ matched check_9283ed4b6456_61 e :=
  listed_iff check_9283ed4b6456_61 e
example : tests check_9283ed4b6456_61 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《河北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1535f49f2335b
原文节选
第五十七条（节选）　（二）采取污染隔离、阻断等措施防止污染扩散；
列明手段与对应事项核对
-/
def check_81c1a6dd6b79_57 : Rule :=
  ⟨"（二）采取", ["污染隔离", "阻断"], "措施", "防止污染扩散"⟩
theorem rule_81c1a6dd6b79_57 (e : Evidence) :
    review check_81c1a6dd6b79_57 e = .listed ↔ matched check_81c1a6dd6b79_57 e :=
  listed_iff check_81c1a6dd6b79_57 e
example : tests check_81c1a6dd6b79_57 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《河北省封山育林条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c48b35b8
原文节选
第十条（节选）　封山育林区内通过承包、租赁、拍卖、股份合作等形式获得使用权的林地，
列明手段与对应事项核对
-/
def check_d9a14071480b_10 : Rule :=
  ⟨"封山育林区内通过", ["承包", "租赁", "拍卖", "股份合作"], "形式", "获得使用权的林地"⟩
theorem rule_d9a14071480b_10 (e : Evidence) :
    review check_d9a14071480b_10 e = .listed ↔ matched check_d9a14071480b_10 e :=
  listed_iff check_d9a14071480b_10 e
example : tests check_d9a14071480b_10 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《河北省民用建筑装饰装修安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5eb8ca8332ad
原文节选
第十九条（节选）　装修人应当在装饰装修前，以口头、张贴公告等方式将装饰装修工程主要事项、施工时间告知邻里，
列明手段与对应事项核对
-/
def check_a922e41480ae_19 : Rule :=
  ⟨"装修人应当在装饰装修前，以", ["口头", "张贴公告"], "方式", "将装饰装修工程主要事项、施工时间告知邻里"⟩
theorem rule_a922e41480ae_19 (e : Evidence) :
    review check_a922e41480ae_19 e = .listed ↔ matched check_a922e41480ae_19 e :=
  listed_iff check_a922e41480ae_19 e
example : tests check_a922e41480ae_19 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《河北省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15358702937c1
原文节选
第十六条（节选）　监察机关、审判机关、检察机关等应当将法治宣传教育融入案件办理过程，结合各自的职责，运用依法公开审理案件、法律文书释法说理、发布解读典型案例等方式，开展法治宣传教育。
列明手段与对应事项核对
-/
def check_413d8c4abd9b_16 : Rule :=
  ⟨"监察机关、审判机关、检察机关等应当将法治宣传教育融入案件办理过程，结合各自的职责，运用", ["依法公开审理案件", "法律文书释法说理", "发布解读典型案例"], "方式", "开展法治宣传教育"⟩
theorem rule_413d8c4abd9b_16 (e : Evidence) :
    review check_413d8c4abd9b_16 e = .listed ↔ matched check_413d8c4abd9b_16 e :=
  listed_iff check_413d8c4abd9b_16 e
example : tests check_413d8c4abd9b_16 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《河北省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15358702937c1
原文节选
第二十六条（节选）　本省实行国家工作人员学法用法考法制度，完善国家工作人员日常学法、领导干部集体学法、重大决策前学法等机制，通过法治培训、年度考法、网络课堂、旁听庭审等方式，增强国家工作人员的法治素养和依法办事能力。
列明手段与对应事项核对
-/
def check_413d8c4abd9b_26 : Rule :=
  ⟨"本省实行国家工作人员学法用法考法制度，完善国家工作人员日常学法、领导干部集体学法、重大决策前学法等机制，通过", ["法治培训", "年度考法", "网络课堂", "旁听庭审"], "方式", "增强国家工作人员的法治素养和依法办事能力"⟩
theorem rule_413d8c4abd9b_26 (e : Evidence) :
    review check_413d8c4abd9b_26 e = .listed ↔ matched check_413d8c4abd9b_26 e :=
  listed_iff check_413d8c4abd9b_26 e
example : tests check_413d8c4abd9b_26 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《河北省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc0d133d03
原文节选
第四条（节选）　本省对非物质文化遗产采取认定、记录、建档等措施予以保存，
列明手段与对应事项核对
-/
def check_0930f9e5febf_4 : Rule :=
  ⟨"本省对非物质文化遗产采取", ["认定", "记录", "建档"], "措施", "予以保存"⟩
theorem rule_0930f9e5febf_4 (e : Evidence) :
    review check_0930f9e5febf_4 e = .listed ↔ matched check_0930f9e5febf_4 e :=
  listed_iff check_0930f9e5febf_4 e
example : tests check_0930f9e5febf_4 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
