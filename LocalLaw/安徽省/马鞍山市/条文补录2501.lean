import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《马鞍山优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcfeb47d3469
原文节选
第三十七条（节选）　市、县（区）人民政府及有关部门应当充分运用互联网、大数据、人工智能、区块链等技术手段，
办理程度核对
-/
def check_1135e221887c_37 : Rule := ⟨"市、县（区）人民政府及有关部门", .quality, "充分", "运用互联网、大数据、人工智能、区块链等技术手段"⟩
theorem rule_1135e221887c_37 (e : Evidence) :
    review check_1135e221887c_37 e = .met ↔ fulfilled check_1135e221887c_37 e :=
  met_iff check_1135e221887c_37 e
example : tests check_1135e221887c_37 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《马鞍山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e70094cb37c5e
原文节选
第三十八条（节选）　市、县（区）人民政府应当逐步推进长期护理保障工作，
办理程度核对
-/
def check_9fdd23174186_38 : Rule := ⟨"市、县（区）人民政府", .quality, "逐步", "推进长期护理保障工作"⟩
theorem rule_9fdd23174186_38 (e : Evidence) :
    review check_9fdd23174186_38 e = .met ↔ fulfilled check_9fdd23174186_38 e :=
  met_iff check_9fdd23174186_38 e
example : tests check_9fdd23174186_38 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《马鞍山市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07ac0a44d07
原文节选
第十三条（节选）　城市更新项目实施主体应当依法办理立项、规划、用地、建设等手续。
行动合法性核对
-/
def check_3c89a3d34a41_13 : Rule := ⟨"城市更新项目实施主体", .lawful, "依法", "办理立项、规划、用地、建设等手续"⟩
theorem rule_3c89a3d34a41_13 (e : Evidence) :
    review check_3c89a3d34a41_13 e = .met ↔ fulfilled check_3c89a3d34a41_13 e :=
  met_iff check_3c89a3d34a41_13 e
example : tests check_3c89a3d34a41_13 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《马鞍山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24e754a60073
原文节选
第五条（节选）　市、县（区）精神文明建设指导委员会成员单位应当按照职责分工做好文明行为促进工作。
行动与明示依据核对
-/
def check_7a374cbff06e_5 : Rule := ⟨"市、县（区）精神文明建设指导委员会成员单位", .reference, "按照职责分工", "做好文明行为促进工作"⟩
theorem rule_7a374cbff06e_5 (e : Evidence) :
    review check_7a374cbff06e_5 e = .met ↔ fulfilled check_7a374cbff06e_5 e :=
  met_iff check_7a374cbff06e_5 e
example : tests check_7a374cbff06e_5 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《马鞍山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24e754a60073
原文节选
第七条（节选）　公民、法人和其他组织应当积极参加文明行为促进活动，
办理程度核对
-/
def check_7a374cbff06e_7 : Rule := ⟨"公民、法人和其他组织", .quality, "积极", "参加文明行为促进活动"⟩
theorem rule_7a374cbff06e_7 (e : Evidence) :
    review check_7a374cbff06e_7 e = .met ↔ fulfilled check_7a374cbff06e_7 e :=
  met_iff check_7a374cbff06e_7 e
example : tests check_7a374cbff06e_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《马鞍山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24e754a60073
原文节选
第八条（节选）　报刊、广播、电视、网络等媒体，应当积极宣传文明行为规范，
办理程度核对
-/
def check_7a374cbff06e_8 : Rule := ⟨"报刊、广播、电视、网络等媒体，", .quality, "积极", "宣传文明行为规范"⟩
theorem rule_7a374cbff06e_8 (e : Evidence) :
    review check_7a374cbff06e_8 e = .met ↔ fulfilled check_7a374cbff06e_8 e :=
  met_iff check_7a374cbff06e_8 e
example : tests check_7a374cbff06e_8 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《马鞍山市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c3fec3a540f
原文节选
第二十一条（节选）　博物馆、图书馆、纪念馆、档案馆和其他文物收藏单位应当妥善保管收藏的文物，
办理程度核对
-/
def check_ca0e308ea003_21 : Rule := ⟨"博物馆、图书馆、纪念馆、档案馆和其他文物收藏单位", .quality, "妥善", "保管收藏的文物"⟩
theorem rule_ca0e308ea003_21 (e : Evidence) :
    review check_ca0e308ea003_21 e = .met ↔ fulfilled check_ca0e308ea003_21 e :=
  met_iff check_ca0e308ea003_21 e
example : tests check_ca0e308ea003_21 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《马鞍山市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a2c183d4d2e
原文节选
第十七条（节选）　果蔬批发市场、农贸市场和屠宰场，应当逐步建设厨余垃圾就地处理设施。
办理程度核对
-/
def check_4bf8addc7eae_17 : Rule := ⟨"果蔬批发市场、农贸市场和屠宰场，", .quality, "逐步", "建设厨余垃圾就地处理设施"⟩
theorem rule_4bf8addc7eae_17 (e : Evidence) :
    review check_4bf8addc7eae_17 e = .met ↔ fulfilled check_4bf8addc7eae_17 e :=
  met_iff check_4bf8addc7eae_17 e
example : tests check_4bf8addc7eae_17 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《马鞍山市采石风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a66e9b5c6063d
原文节选
第十五条（节选）　风景名胜区内的林木植被、野生动植物、地形地貌、山体岩石、江河水体等自然景物和纪念性建筑、文物古迹、历史遗迹、园林等人文景物，均属风景名胜资源，应当依法予以保护。
行动合法性核对
-/
def check_0d0b2a2ed124_15 : Rule := ⟨"风景名胜区内的林木植被、野生动植物、地形地貌、山体岩石、江河水体等自然景物和纪念性建筑、文物古迹、历史遗迹、园林等人文景物，均属风景名胜资源，", .lawful, "依法", "予以保护"⟩
theorem rule_0d0b2a2ed124_15 (e : Evidence) :
    review check_0d0b2a2ed124_15 e = .met ↔ fulfilled check_0d0b2a2ed124_15 e :=
  met_iff check_0d0b2a2ed124_15 e
example : tests check_0d0b2a2ed124_15 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
