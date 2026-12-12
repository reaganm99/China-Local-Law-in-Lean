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

/- 《济宁市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bac552dbd2ab0
原文节选
第十四条（节选）　任何单位和个人不得擅自移动或者损毁古树名木保护标志和保护设施。
普遍禁止
-/
def check_e692d64eda79_14 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动或者损毁古树名木保护标志和保护设施", true⟩
theorem rule_e692d64eda79_14 (xs : List Entry) :
    review check_e692d64eda79_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e692d64eda79_14 x :=
  witness _ _
example : tests check_e692d64eda79_14 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《济宁市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc8cdc17272c
原文节选
第五条（节选）　各级人民政府应当支持城市绿化科学研究，推广先进技术和优良植物品种，发展节约型绿化，推进海绵型绿地建设。
各级职责
-/
def check_ff61b9dc1ac9_5 : Rule := ⟨.localLevels, "各级人民政府", "支持城市绿化科学研究，推广先进技术和优良植物品种，发展节约型绿化，推进海绵型绿地建设", false⟩
theorem rule_ff61b9dc1ac9_5 (xs : List Entry) :
    review check_ff61b9dc1ac9_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ff61b9dc1ac9_5 x :=
  witness _ _
example : tests check_ff61b9dc1ac9_5 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《济宁市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d54a889df1836
原文节选
第六条（节选）　村民委员会、居民委员会应当协助镇人民政府、街道办事处开展城镇容貌和环境卫生管理工作，动员、组织村民、居民维护城镇容貌和环境卫生。
村居委员会职责
-/
def check_4142b0dcd456_6 : Rule := ⟨.committees, "村民委员会、居民委员会", "协助镇人民政府、街道办事处开展城镇容貌和环境卫生管理工作，动员、组织村民、居民维护城镇容貌和环境卫生", false⟩
theorem rule_4142b0dcd456_6 (xs : List Entry) :
    review check_4142b0dcd456_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4142b0dcd456_6 x :=
  witness _ _
example : tests check_4142b0dcd456_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《济宁市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d54a889df1836
原文节选
第二十六条（节选）　任何单位和个人不得擅自在城镇道路两侧和公共场所搭建商亭、棚厦等非永久性建（构）筑物或者其他设施。
普遍禁止
-/
def check_4142b0dcd456_26 : Rule := ⟨.publicActors, "任何单位和个人", "擅自在城镇道路两侧和公共场所搭建商亭、棚厦等非永久性建（构）筑物或者其他设施", true⟩
theorem rule_4142b0dcd456_26 (xs : List Entry) :
    review check_4142b0dcd456_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4142b0dcd456_26 x :=
  witness _ _
example : tests check_4142b0dcd456_26 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《济宁市大运河岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f4d66221117
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当结合河长制的落实，建立健全大运河岸线巡查工作机制，及时发现、报告和制止违反大运河岸线保护管理规定的行为。
乡镇和街道职责
-/
def check_461c8651c8b6_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "结合河长制的落实，建立健全大运河岸线巡查工作机制，及时发现、报告和制止违反大运河岸线保护管理规定的行为", false⟩
theorem rule_461c8651c8b6_4 (xs : List Entry) :
    review check_461c8651c8b6_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_461c8651c8b6_4 x :=
  witness _ _
example : tests check_461c8651c8b6_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《济宁市大运河岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f4d66221117
原文节选
第二十条（节选）　任何单位和个人不得擅自移动、损毁、掩盖界桩和标志牌。
普遍禁止
-/
def check_461c8651c8b6_20 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动、损毁、掩盖界桩和标志牌", true⟩
theorem rule_461c8651c8b6_20 (xs : List Entry) :
    review check_461c8651c8b6_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_461c8651c8b6_20 x :=
  witness _ _
example : tests check_461c8651c8b6_20 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《济宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd75ab47c1996
原文节选
第六条（节选）　乡镇人民政府、街道办事处应当将文明行为促进工作纳入工作日程，做好本辖区内的文明行为促进工作。
乡镇和街道职责
-/
def check_cc49fe915bac_6 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "将文明行为促进工作纳入工作日程，做好本辖区内的文明行为促进工作", false⟩
theorem rule_cc49fe915bac_6 (xs : List Entry) :
    review check_cc49fe915bac_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cc49fe915bac_6 x :=
  witness _ _
example : tests check_cc49fe915bac_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《济宁市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e561335f3a
原文节选
第四十三条（节选）　任何单位和个人不得破坏水质自动监测设备。
普遍禁止
-/
def check_037a28b8c8f0_43 : Rule := ⟨.publicActors, "任何单位和个人", "破坏水质自动监测设备", true⟩
theorem rule_037a28b8c8f0_43 (xs : List Entry) :
    review check_037a28b8c8f0_43 xs = .conflict ↔ ∃ x ∈ xs, contrary check_037a28b8c8f0_43 x :=
  witness _ _
example : tests check_037a28b8c8f0_43 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《济宁市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b35777f6709e2
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当按照职责做好湿地保护的相关工作。
乡镇和街道职责
-/
def check_868d250f2187_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照职责做好湿地保护的相关工作", false⟩
theorem rule_868d250f2187_5 (xs : List Entry) :
    review check_868d250f2187_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_868d250f2187_5 x :=
  witness _ _
example : tests check_868d250f2187_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《济宁市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174422bdb0b00d9
原文节选
第三条（节选）　乡镇人民政府和街道办事处应当将燃放烟花爆竹安全管理纳入社会治理工作，加强组织协调和指导监督，做好宣传、告知、巡查等工作。
乡镇和街道职责
-/
def check_99903a929475_3 : Rule := ⟨.townAndStreet, "乡镇人民政府和街道办事处", "将燃放烟花爆竹安全管理纳入社会治理工作，加强组织协调和指导监督，做好宣传、告知、巡查等工作", false⟩
theorem rule_99903a929475_3 (xs : List Entry) :
    review check_99903a929475_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_99903a929475_3 x :=
  witness _ _
example : tests check_99903a929475_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《济宁市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186352346721eec
原文节选
第三条（节选）　乡镇人民政府、街道办事处应当协助上级人民政府有关部门依法履行电梯安全监督管理职责。
乡镇和街道职责
-/
def check_a42c22527636_3 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助上级人民政府有关部门依法履行电梯安全监督管理职责", false⟩
theorem rule_a42c22527636_3 (xs : List Entry) :
    review check_a42c22527636_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a42c22527636_3 x :=
  witness _ _
example : tests check_a42c22527636_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《济宁市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186352346721eec
原文节选
第二十六条（节选）　乡镇人民政府、街道办事处应当采取有效措施，维护社区稳定，协助特种设备安全监督管理部门督促相关单位及时消除电梯事故隐患。
乡镇和街道职责
-/
def check_a42c22527636_26 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "采取有效措施，维护社区稳定，协助特种设备安全监督管理部门督促相关单位及时消除电梯事故隐患", false⟩
theorem rule_a42c22527636_26 (xs : List Entry) :
    review check_a42c22527636_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a42c22527636_26 x :=
  witness _ _
example : tests check_a42c22527636_26 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
