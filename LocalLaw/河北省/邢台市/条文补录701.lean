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

/- 《邢台市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a61162c782b73
原文节选
第十二条（节选）　任何单位和个人不得擅自设置、移动、涂改或者毁损标识牌。
普遍禁止
-/
def check_4c5890a747ac_12 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置、移动、涂改或者毁损标识牌", true⟩
theorem rule_4c5890a747ac_12 (xs : List Entry) :
    review check_4c5890a747ac_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4c5890a747ac_12 x :=
  witness _ _
example : tests check_4c5890a747ac_12 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《邢台市住宅小区消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15373c60335ba
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当明确消防工作专门力量，建立健全住宅小区消防安全工作制度，落实网格化管理措施，依法开展消防宣传教育、消防隐患日常排查、火灾预防、应急疏散演练等工作，指导、支持和帮助居民委员会、村民委员会开展群众性的消防工作。
乡镇和街道职责
-/
def check_7ea45063f623_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "明确消防工作专门力量，建立健全住宅小区消防安全工作制度，落实网格化管理措施，依法开展消防宣传教育、消防隐患日常排查、火灾预防、应急疏散演练等工作，指导、支持和帮助居民委员会、村民委员会开展群众性的消防工作", false⟩
theorem rule_7ea45063f623_4 (xs : List Entry) :
    review check_7ea45063f623_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7ea45063f623_4 x :=
  witness _ _
example : tests check_7ea45063f623_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《邢台市住宅小区消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15373c60335ba
原文节选
第六条（节选）　居民委员会、村民委员会应当建立并落实对住宅小区内无人抚养、赡养、扶养或者监护的未成年人、老年人、残疾人和精神障碍患者等重点人员的消防安全登记、救助制度。
村居委员会职责
-/
def check_7ea45063f623_6 : Rule := ⟨.committees, "居民委员会、村民委员会", "建立并落实对住宅小区内无人抚养、赡养、扶养或者监护的未成年人、老年人、残疾人和精神障碍患者等重点人员的消防安全登记、救助制度", false⟩
theorem rule_7ea45063f623_6 (xs : List Entry) :
    review check_7ea45063f623_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7ea45063f623_6 x :=
  witness _ _
example : tests check_7ea45063f623_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《邢台市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b81ca01508
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当协助开展历史文化名城保护的具体工作。
乡镇和街道职责
-/
def check_30d470be526d_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "协助开展历史文化名城保护的具体工作", false⟩
theorem rule_30d470be526d_4 (xs : List Entry) :
    review check_30d470be526d_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_30d470be526d_4 x :=
  witness _ _
example : tests check_30d470be526d_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《邢台市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b81ca01508
原文节选
第二十六条（节选）　任何单位和个人不得损坏或者擅自迁移、拆除历史建筑。
普遍禁止
-/
def check_30d470be526d_26 : Rule := ⟨.publicActors, "任何单位和个人", "损坏或者擅自迁移、拆除历史建筑", true⟩
theorem rule_30d470be526d_26 (xs : List Entry) :
    review check_30d470be526d_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_30d470be526d_26 x :=
  witness _ _
example : tests check_30d470be526d_26 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《邢台市城乡生活垃圾处理一体化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01688352e3d11988
原文节选
第十五条（节选）　任何单位和个人不得建设不符合技术规范的生活垃圾填埋场和焚烧炉。
普遍禁止
-/
def check_46c7c08395e7_15 : Rule := ⟨.publicActors, "任何单位和个人", "建设不符合技术规范的生活垃圾填埋场和焚烧炉", true⟩
theorem rule_46c7c08395e7_15 (xs : List Entry) :
    review check_46c7c08395e7_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_46c7c08395e7_15 x :=
  witness _ _
example : tests check_46c7c08395e7_15 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《邢台市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f405b3a117f
原文节选
第三条（节选）　乡（镇）人民政府、街道办事处应当配合有关部门做好本行政区域内供热的组织、协调和指导工作。
乡镇和街道职责
-/
def check_80c65d310abd_3 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "配合有关部门做好本行政区域内供热的组织、协调和指导工作", false⟩
theorem rule_80c65d310abd_3 (xs : List Entry) :
    review check_80c65d310abd_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_80c65d310abd_3 x :=
  witness _ _
example : tests check_80c65d310abd_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《邢台市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b736cc582548
原文节选
第二十一条（节选）　任何单位和个人不得在城市建筑物、构筑物和其他设施以及树木上涂写、刻画。
普遍禁止
-/
def check_b29cbe1416e3_21 : Rule := ⟨.publicActors, "任何单位和个人", "在城市建筑物、构筑物和其他设施以及树木上涂写、刻画", true⟩
theorem rule_b29cbe1416e3_21 (xs : List Entry) :
    review check_b29cbe1416e3_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b29cbe1416e3_21 x :=
  witness _ _
example : tests check_b29cbe1416e3_21 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《邢台市快递业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018edfc69dce4e85
原文节选
第三条（节选）　乡镇人民政府、街道办事处应当按照网格化布局要求，协调推动村庄、社区、学校、商业中心、交通枢纽等区域的快递末端服务设施配套建设。
乡镇和街道职责
-/
def check_34e1cbc683f0_3 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照网格化布局要求，协调推动村庄、社区、学校、商业中心、交通枢纽等区域的快递末端服务设施配套建设", false⟩
theorem rule_34e1cbc683f0_3 (xs : List Entry) :
    review check_34e1cbc683f0_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_34e1cbc683f0_3 x :=
  witness _ _
example : tests check_34e1cbc683f0_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《邢台市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e056117db0e48
原文节选
第五条（节选）　村（居）民委员会应当加强文明行为的宣传引导，推动将文明行为基本要求纳入村规民约、居民公约，协助做好文明行为促进工作。
村居委员会职责
-/
def check_21bfd8a7fbb4_5 : Rule := ⟨.committees, "村（居）民委员会", "加强文明行为的宣传引导，推动将文明行为基本要求纳入村规民约、居民公约，协助做好文明行为促进工作", false⟩
theorem rule_21bfd8a7fbb4_5 (xs : List Entry) :
    review check_21bfd8a7fbb4_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_21bfd8a7fbb4_5 x :=
  witness _ _
example : tests check_21bfd8a7fbb4_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《邢台市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657a64f9a30aab
原文节选
第十一条（节选）　任何单位和个人不得在禁采区内和禁采期期间进行采砂活动。
普遍禁止
-/
def check_f451e0e16617_11 : Rule := ⟨.publicActors, "任何单位和个人", "在禁采区内和禁采期期间进行采砂活动", true⟩
theorem rule_f451e0e16617_11 (xs : List Entry) :
    review check_f451e0e16617_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f451e0e16617_11 x :=
  witness _ _
example : tests check_f451e0e16617_11 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
