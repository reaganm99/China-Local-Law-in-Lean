import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《泸州市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bc0616ec5
原文节选
第三十八条（节选）　房地产开发企业、房地产权利人、房地产中介服务机构在房地产广告发布中作出可以改变房屋结构、使用面积等虚假或引人误解的宣传的，依照《中华人民共和国广告法》的规定予以处罚。
明列前提下的处罚条件及认定核对
-/
def check_c33ddbb2cd12_38 : Rule :=
  ⟨"房地产开发企业、房地产权利人、房地产中介服务机构在房地产广告发布中作出可以改变房屋结构、使用面积等虚假或引人误解的宣传的", "依照《中华人民共和国广告法》的规定予以处罚", .impose⟩
theorem rule_c33ddbb2cd12_38 (e : Evidence) :
    inspectCase check_c33ddbb2cd12_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c33ddbb2cd12_38.situation = .yes ∧ e.responseScope check_c33ddbb2cd12_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c33ddbb2cd12_38.branch e = .yes ∧
    e.record check_c33ddbb2cd12_38.branch check_c33ddbb2cd12_38.response = .yes :=
  documented_iff check_c33ddbb2cd12_38 e
example : tests check_c33ddbb2cd12_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
