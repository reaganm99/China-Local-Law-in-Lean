import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《杭州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b387017356f7360906cf
原文节选
第八条（节选）　（三）采取上门探视、电话询问等方式，定期探访高龄、独居、特殊困难等居家老年人，
列明手段与对应事项核对
-/
def check_c8036594617d_8 : Rule :=
  ⟨"（三）采取", ["上门探视", "电话询问"], "方式", "定期探访高龄、独居、特殊困难等居家老年人"⟩
theorem rule_c8036594617d_8 (e : Evidence) :
    review check_c8036594617d_8 e = .listed ↔ matched check_c8036594617d_8 e :=
  listed_iff check_c8036594617d_8 e
example : tests check_c8036594617d_8 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《杭州市数据流通交易促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944a53f2c10bf0
原文节选
第三十六条（节选）　（二）数据流通交易，是指以数据产品、数据服务等为标的，采取开放、共享、交换、交易等方式流通数据的活动。
列明手段与对应事项核对
-/
def check_920313a43a78_36 : Rule :=
  ⟨"（二）数据流通交易，是指以数据产品、数据服务等为标的，采取", ["开放", "共享", "交换", "交易"], "方式", "流通数据的活动"⟩
theorem rule_920313a43a78_36 (e : Evidence) :
    review check_920313a43a78_36 e = .listed ↔ matched check_920313a43a78_36 e :=
  listed_iff check_920313a43a78_36 e
example : tests check_920313a43a78_36 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《杭州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edc8752d8b
原文节选
第三十四条（节选）　市和区、县（市）人民政府依法对科普事业实行税收优惠，鼓励境内外的社会组织和个人通过捐赠财产、设立科普基金等形式资助科普事业。
列明手段与对应事项核对
-/
def check_beb278225c00_34 : Rule :=
  ⟨"市和区、县（市）人民政府依法对科普事业实行税收优惠，鼓励境内外的社会组织和个人通过", ["捐赠财产", "设立科普基金"], "形式", "资助科普事业"⟩
theorem rule_beb278225c00_34 (e : Evidence) :
    review check_beb278225c00_34 e = .listed ↔ matched check_beb278225c00_34 e :=
  listed_iff check_beb278225c00_34 e
example : tests check_beb278225c00_34 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《杭州高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3bbf078337c0
原文节选
第二十七条（节选）　高新区应当创新土地使用权配置方式，对符合国土空间规划和产业政策的工业用地，鼓励采取弹性年期出让、长期租赁、租赁出让相结合、先租赁后出让等方式促进土地集约利用，
列明手段与对应事项核对
-/
def check_d85438399aa2_27 : Rule :=
  ⟨"高新区应当创新土地使用权配置方式，对符合国土空间规划和产业政策的工业用地，鼓励采取", ["弹性年期出让", "长期租赁", "租赁出让相结合", "先租赁后出让"], "方式", "促进土地集约利用"⟩
theorem rule_d85438399aa2_27 (e : Evidence) :
    review check_d85438399aa2_27 e = .listed ↔ matched check_d85438399aa2_27 e :=
  listed_iff check_d85438399aa2_27 e
example : tests check_d85438399aa2_27 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
