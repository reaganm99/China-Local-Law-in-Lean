import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《甘肃省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188dd22beec5934
原文节选
第二条（节选）　省人大常委会的人事任免工作必须坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持以人民为中心，坚持和发展全过程人民民主，坚持民主集中制，坚持严格依法办事，实现党管干部原则与人大常委会依法行使任免权相统一。
同一义务下的连续要求记录
-/
def check_ca15c11ff6fa_2 : Rule :=
  ⟨"省人大常委会的人事任免工作", ["坚持中国共产党的领导", "坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导", "坚持以人民为中心", "坚持和发展全过程人民民主", "坚持民主集中制", "坚持严格依法办事", "实现党管干部原则与人大常委会依法行使任免权相统一"]⟩
theorem rule_ca15c11ff6fa_2 (e : Evidence) :
    complete check_ca15c11ff6fa_2 e = true ↔ e.sameCase = true ∧ e.context check_ca15c11ff6fa_2.subject = .yes ∧
      (∃ a ∈ check_ca15c11ff6fa_2.actions, documented check_ca15c11ff6fa_2 e a = true) ∧
      ∀ a ∈ check_ca15c11ff6fa_2.actions, e.applicable a = .no ∨ documented check_ca15c11ff6fa_2 e a = true :=
  complete_iff check_ca15c11ff6fa_2 e
set_option maxRecDepth 4096 in
example : tests check_ca15c11ff6fa_2 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《甘肃省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10b375f429f0
原文节选
第四十六条（节选）　省人民政府及其有关部门应当深入推进实施“东数西算”工程，加快建设全国一体化算力网络国家枢纽节点（甘肃）和庆阳数据中心等集群，推动算力基础设施规模化、集约化、绿色化发展，合理配置通用计算、智能计算、超级计算等多元算力，对接京津冀、长三角、粤港澳大湾区等区域算力需求，提升算力对外输出和服务能力。
同一义务下的连续要求记录
-/
def check_178da1c14f8d_46 : Rule :=
  ⟨"省人民政府及其有关部门", ["深入推进实施“东数西算”工程", "加快建设全国一体化算力网络国家枢纽节点（甘肃）和庆阳数据中心等集群", "推动算力基础设施规模化、集约化、绿色化发展", "合理配置通用计算、智能计算、超级计算等多元算力", "对接京津冀、长三角、粤港澳大湾区等区域算力需求", "提升算力对外输出和服务能力"]⟩
theorem rule_178da1c14f8d_46 (e : Evidence) :
    complete check_178da1c14f8d_46 e = true ↔ e.sameCase = true ∧ e.context check_178da1c14f8d_46.subject = .yes ∧
      (∃ a ∈ check_178da1c14f8d_46.actions, documented check_178da1c14f8d_46 e a = true) ∧
      ∀ a ∈ check_178da1c14f8d_46.actions, e.applicable a = .no ∨ documented check_178da1c14f8d_46 e a = true :=
  complete_iff check_178da1c14f8d_46 e
set_option maxRecDepth 4096 in
example : tests check_178da1c14f8d_46 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《甘肃省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10cf3ec62a2f
原文节选
第三条（节选）　科学技术进步工作应当贯彻创新驱动发展战略，坚持科技创新在现代化建设全局中的核心地位，积极融入“一带一路”建设、西部大开发、黄河流域生态保护和高质量发展，统筹推进教育科技人才体制机制一体改革，推动科技创新和产业创新深度融合，加快创新型甘肃建设。
同一义务下的连续要求记录
-/
def check_f2dfcc3c08bb_3 : Rule :=
  ⟨"科学技术进步工作", ["贯彻创新驱动发展战略", "坚持科技创新在现代化建设全局中的核心地位", "积极融入“一带一路”建设、西部大开发、黄河流域生态保护和高质量发展", "统筹推进教育科技人才体制机制一体改革", "推动科技创新和产业创新深度融合", "加快创新型甘肃建设"]⟩
theorem rule_f2dfcc3c08bb_3 (e : Evidence) :
    complete check_f2dfcc3c08bb_3 e = true ↔ e.sameCase = true ∧ e.context check_f2dfcc3c08bb_3.subject = .yes ∧
      (∃ a ∈ check_f2dfcc3c08bb_3.actions, documented check_f2dfcc3c08bb_3 e a = true) ∧
      ∀ a ∈ check_f2dfcc3c08bb_3.actions, e.applicable a = .no ∨ documented check_f2dfcc3c08bb_3 e a = true :=
  complete_iff check_f2dfcc3c08bb_3 e
set_option maxRecDepth 4096 in
example : tests check_f2dfcc3c08bb_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
