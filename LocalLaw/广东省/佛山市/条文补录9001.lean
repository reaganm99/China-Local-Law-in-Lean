import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《佛山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921cfa76ed692f
原文节选
第六条（节选）　市人民代表大会常务委员会通过立法规划、年度立法计划、专项立法计划等形式，加强对立法工作的统筹安排。
列明手段与对应事项核对
-/
def check_2dca31dee04a_6 : Rule :=
  ⟨"市人民代表大会常务委员会通过", ["立法规划", "年度立法计划", "专项立法计划"], "形式", "加强对立法工作的统筹安排"⟩
theorem rule_2dca31dee04a_6 (e : Evidence) :
    review check_2dca31dee04a_6 e = .listed ↔ matched check_2dca31dee04a_6 e :=
  listed_iff check_2dca31dee04a_6 e
example : tests check_2dca31dee04a_6 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《佛山市市场主体服务条例》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a4efb20c352d
原文节选
第十九条（节选）　（二）建立有效的社会动员机制，鼓励市场主体开展互助，采取调整薪酬、弹性工时、轮岗轮休等方式，稳定劳动关系，
列明手段与对应事项核对
-/
def check_72e00d8bb50e_19 : Rule :=
  ⟨"（二）建立有效的社会动员机制，鼓励市场主体开展互助，采取", ["调整薪酬", "弹性工时", "轮岗轮休"], "方式", "稳定劳动关系"⟩
theorem rule_72e00d8bb50e_19 (e : Evidence) :
    review check_72e00d8bb50e_19 e = .listed ↔ matched check_72e00d8bb50e_19 e :=
  listed_iff check_72e00d8bb50e_19 e
example : tests check_72e00d8bb50e_19 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《佛山市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd74882242b5c
原文节选
第十三条（节选）　市、区残疾人联合会可以会同同级人民政府有关部门，在社区康复场所设立心理咨询服务室，通过培训专兼职社会工作者和心理工作者、引入社会力量等方式，为残疾人及其家属提供心理辅导、情绪疏解等心理健康服务。
列明手段与对应事项核对
-/
def check_ad368ed28607_13 : Rule :=
  ⟨"市、区残疾人联合会可以会同同级人民政府有关部门，在社区康复场所设立心理咨询服务室，通过", ["培训专兼职社会工作者和心理工作者", "引入社会力量"], "方式", "为残疾人及其家属提供心理辅导、情绪疏解等心理健康服务"⟩
theorem rule_ad368ed28607_13 (e : Evidence) :
    review check_ad368ed28607_13 e = .listed ↔ matched check_ad368ed28607_13 e :=
  listed_iff check_ad368ed28607_13 e
example : tests check_ad368ed28607_13 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
