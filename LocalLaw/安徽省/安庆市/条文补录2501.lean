import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《安庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b3327b877ce
原文节选
第七条（节选）　市、县（市、区）人民政府及有关部门应当全面落实国家市场准入负面清单制度。
办理程度核对
-/
def check_7cdc6358b6c6_7 : Rule := ⟨"市、县（市、区）人民政府及有关部门", .quality, "全面", "落实国家市场准入负面清单制度"⟩
theorem rule_7cdc6358b6c6_7 (e : Evidence) :
    review check_7cdc6358b6c6_7 e = .met ↔ fulfilled check_7cdc6358b6c6_7 e :=
  met_iff check_7cdc6358b6c6_7 e
example : tests check_7cdc6358b6c6_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b3327b877ce
原文节选
第十五条（节选）　市、县（市、区）人民政府制定国土空间规划应当充分考虑产业发展规划用地需求，
办理程度核对
-/
def check_7cdc6358b6c6_15 : Rule := ⟨"市、县（市、区）人民政府制定国土空间规划", .quality, "充分", "考虑产业发展规划用地需求"⟩
theorem rule_7cdc6358b6c6_15 (e : Evidence) :
    review check_7cdc6358b6c6_15 e = .met ↔ fulfilled check_7cdc6358b6c6_15 e :=
  met_iff check_7cdc6358b6c6_15 e
example : tests check_7cdc6358b6c6_15 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安庆市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a55d0ba4fc0
原文节选
第十一条（节选）　供水、排水、燃气、电力、通讯、邮政等单位应当严格遵守市政公用设施管理法律、法规和规章的规定，
办理程度核对
-/
def check_574d7433afa3_11 : Rule := ⟨"供水、排水、燃气、电力、通讯、邮政等单位", .quality, "严格", "遵守市政公用设施管理法律、法规和规章的规定"⟩
theorem rule_574d7433afa3_11 (e : Evidence) :
    review check_574d7433afa3_11 e = .met ↔ fulfilled check_574d7433afa3_11 e :=
  met_iff check_574d7433afa3_11 e
example : tests check_574d7433afa3_11 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安庆市天柱山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a56544038ce
原文节选
第十五条（节选）　风景名胜区的地形地貌、山体、岩石、水体、林木植被、野生动植物、特殊地质环境等自然景物和文物古迹、寺庙、园林建筑、石雕石刻等人文景物以及其所处的环境，均属风景名胜资源，应当依法予以保护。
行动合法性核对
-/
def check_1477b432ceba_15 : Rule := ⟨"风景名胜区的地形地貌、山体、岩石、水体、林木植被、野生动植物、特殊地质环境等自然景物和文物古迹、寺庙、园林建筑、石雕石刻等人文景物以及其所处的环境，均属风景名胜资源，", .lawful, "依法", "予以保护"⟩
theorem rule_1477b432ceba_15 (e : Evidence) :
    review check_1477b432ceba_15 e = .met ↔ fulfilled check_1477b432ceba_15 e :=
  met_iff check_1477b432ceba_15 e
example : tests check_1477b432ceba_15 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fc8f1d53294
原文节选
第八条（节选）　报刊、广播、电视、网络等媒体应当积极宣传文明行为、倡导文明理念，
办理程度核对
-/
def check_85609d084b91_8 : Rule := ⟨"报刊、广播、电视、网络等媒体", .quality, "积极", "宣传文明行为、倡导文明理念"⟩
theorem rule_85609d084b91_8 (e : Evidence) :
    review check_85609d084b91_8 e = .met ↔ fulfilled check_85609d084b91_8 e :=
  met_iff check_85609d084b91_8 e
example : tests check_85609d084b91_8 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安庆市无废城市建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d79550f0321
原文节选
第四条（节选）　无废城市建设是全社会的共同责任，任何单位和个人都应当积极参与、支持无废城市建设，
办理程度核对
-/
def check_2460bbe74fb5_4 : Rule := ⟨"无废城市建设是全社会的共同责任，任何单位和个人都", .quality, "积极", "参与、支持无废城市建设"⟩
theorem rule_2460bbe74fb5_4 (e : Evidence) :
    review check_2460bbe74fb5_4 e = .met ↔ fulfilled check_2460bbe74fb5_4 e :=
  met_iff check_2460bbe74fb5_4 e
example : tests check_2460bbe74fb5_4 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安庆市菱湖风景区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a56da7a5c95
原文节选
第十条（节选）　风景区内的水体、植被、地形地貌等自然景观以及园林建筑、文物古迹、历史遗址等人文景观，应当依法予以保护。
行动合法性核对
-/
def check_fd76dc0af5b4_10 : Rule := ⟨"风景区内的水体、植被、地形地貌等自然景观以及园林建筑、文物古迹、历史遗址等人文景观，", .lawful, "依法", "予以保护"⟩
theorem rule_fd76dc0af5b4_10 (e : Evidence) :
    review check_fd76dc0af5b4_10 e = .met ↔ fulfilled check_fd76dc0af5b4_10 e :=
  met_iff check_fd76dc0af5b4_10 e
example : tests check_fd76dc0af5b4_10 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安庆市菱湖风景区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a56da7a5c95
原文节选
第二十三条（节选）　风景区管理机构和有关主管部门，应当按照职责对游乐项目、设施的安全进行监督和管理，
行动与明示依据核对
-/
def check_fd76dc0af5b4_23 : Rule := ⟨"风景区管理机构和有关主管部门，", .reference, "按照职责", "对游乐项目、设施的安全进行监督和管理"⟩
theorem rule_fd76dc0af5b4_23 (e : Evidence) :
    review check_fd76dc0af5b4_23 e = .met ↔ fulfilled check_fd76dc0af5b4_23 e :=
  met_iff check_fd76dc0af5b4_23 e
example : tests check_fd76dc0af5b4_23 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
