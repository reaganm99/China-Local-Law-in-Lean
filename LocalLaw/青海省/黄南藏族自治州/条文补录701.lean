import LocalLaw.Reach

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《黄南藏族自治州城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada0183595a37ca2f84
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当坚持党组织对城乡社区各类组织和各项工作的领导，整合城乡社区治理资源，组织实施城乡社区综合治理、公共服务、平安建设及其检查考核等具体工作，指导和帮助村（居）民委员会开展工作，确保党的路线方针政策得到全面贯彻落实。
乡镇和街道职责
-/
def check_d296dc6e4d52_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "坚持党组织对城乡社区各类组织和各项工作的领导，整合城乡社区治理资源，组织实施城乡社区综合治理、公共服务、平安建设及其检查考核等具体工作，指导和帮助村（居）民委员会开展工作，确保党的路线方针政策得到全面贯彻落实", false⟩
theorem rule_d296dc6e4d52_5 (xs : List Entry) :
    review check_d296dc6e4d52_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d296dc6e4d52_5 x :=
  witness _ _
example : tests check_d296dc6e4d52_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黄南藏族自治州城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada0183595a37ca2f84
原文节选
第三十条（节选）　乡（镇）人民政府、街道办事处应当按照有关规定，科学划分城乡社区服务管理网格，构建网格化管理、精细化服务、信息化支撑、开放共享的基层管理服务平台。
乡镇和街道职责
-/
def check_d296dc6e4d52_30 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "按照有关规定，科学划分城乡社区服务管理网格，构建网格化管理、精细化服务、信息化支撑、开放共享的基层管理服务平台", false⟩
theorem rule_d296dc6e4d52_30 (xs : List Entry) :
    review check_d296dc6e4d52_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d296dc6e4d52_30 x :=
  witness _ _
example : tests check_d296dc6e4d52_30 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黄南藏族自治州城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada0183595a37ca2f84
原文节选
第三十四条（节选）　乡镇人民政府、街道办事处应当指导业主委员会、物业管理委员会和物业服务企业参与社区治理活动。
乡镇和街道职责
-/
def check_d296dc6e4d52_34 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "指导业主委员会、物业管理委员会和物业服务企业参与社区治理活动", false⟩
theorem rule_d296dc6e4d52_34 (xs : List Entry) :
    review check_d296dc6e4d52_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d296dc6e4d52_34 x :=
  witness _ _
example : tests check_d296dc6e4d52_34 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
