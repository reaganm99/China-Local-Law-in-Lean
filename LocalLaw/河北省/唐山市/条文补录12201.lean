import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《唐山市优化营商环境若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b4636c6c3754
原文节选
第一条（节选）　为了持续优化营商环境，维护经营主体合法权益，提高投资吸引力和发展竞争力，推动唐山高质量发展，根据国务院《优化营商环境条例》、《河北省优化营商环境条例》和有关法律、法规的规定，结合本市实际，制定本规定。
制定目的与依据及本地背景核对
-/
def check_e0e297951f33_1 : Rule :=
  ⟨["持续优化营商环境", "维护经营主体合法权益", "提高投资吸引力和发展竞争力", "推动唐山高质量发展"], some "根据国务院《优化营商环境条例》、《河北省优化营商环境条例》和有关法律、法规的规定", some "结合本市实际"⟩
theorem rule_e0e297951f33_1 (e : Review) :
    linked check_e0e297951f33_1 e = true ↔ e.sameVersion = true ∧ check_e0e297951f33_1.goals ≠ [] ∧
      (∀ g ∈ check_e0e297951f33_1.goals, e.supported g = true) ∧
      (∀ s, check_e0e297951f33_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e0e297951f33_1.background = some s → e.identified s = true) :=
  linked_iff check_e0e297951f33_1 e
set_option maxRecDepth 4096 in
example : tests check_e0e297951f33_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《唐山市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eca27cbf87232
原文节选
第一条（节选）　为了加强和规范地名管理，适应经济社会发展、人民生产生活和对外交往的需要，传承发展中华优秀文化，根据国务院《地名管理条例》及有关法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_314aa3062457_1 : Rule :=
  ⟨["加强和规范地名管理", "适应经济社会发展、人民生产生活和对外交往的需要", "传承发展中华优秀文化"], some "根据国务院《地名管理条例》及有关法律、法规", some "结合本市实际"⟩
theorem rule_314aa3062457_1 (e : Review) :
    linked check_314aa3062457_1 e = true ↔ e.sameVersion = true ∧ check_314aa3062457_1.goals ≠ [] ∧
      (∀ g ∈ check_314aa3062457_1.goals, e.supported g = true) ∧
      (∀ s, check_314aa3062457_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_314aa3062457_1.background = some s → e.identified s = true) :=
  linked_iff check_314aa3062457_1 e
set_option maxRecDepth 4096 in
example : tests check_314aa3062457_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《唐山市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c593f5d7f
原文节选
第一条（节选）　为规范和促进志愿服务活动，弘扬新唐山人文精神，倡导奉献、友爱、互助、进步的志愿精神，保障志愿者、志愿服务组织的合法权益，根据本市实际情况和有关法律、法规规定，制定本条例。
制定目的与明列依据核对
-/
def check_871dc37d252a_1 : Rule :=
  ⟨["规范和促进志愿服务活动", "弘扬新唐山人文精神", "倡导奉献、友爱、互助、进步的志愿精神", "保障志愿者、志愿服务组织的合法权益"], some "根据本市实际情况和有关法律、法规规定", none⟩
theorem rule_871dc37d252a_1 (e : Review) :
    linked check_871dc37d252a_1 e = true ↔ e.sameVersion = true ∧ check_871dc37d252a_1.goals ≠ [] ∧
      (∀ g ∈ check_871dc37d252a_1.goals, e.supported g = true) ∧
      (∀ s, check_871dc37d252a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_871dc37d252a_1.background = some s → e.identified s = true) :=
  linked_iff check_871dc37d252a_1 e
set_option maxRecDepth 4096 in
example : tests check_871dc37d252a_1 =
    [true, false, false, false, false, false, true, false] := by rfl

/- 《唐山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c109907ee24e9
原文节选
第一条（节选）　为培育和践行社会主义核心价值观，巩固和扩大全国文明城市创建成果，规范引导文明行为，提升公民文明素质和社会文明程度，推进精神文明建设，根据宪法和有关法律法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_0630051f09c8_1 : Rule :=
  ⟨["培育和践行社会主义核心价值观", "巩固和扩大全国文明城市创建成果", "规范引导文明行为", "提升公民文明素质和社会文明程度", "推进精神文明建设"], some "根据宪法和有关法律法规", some "结合本市实际"⟩
theorem rule_0630051f09c8_1 (e : Review) :
    linked check_0630051f09c8_1 e = true ↔ e.sameVersion = true ∧ check_0630051f09c8_1.goals ≠ [] ∧
      (∀ g ∈ check_0630051f09c8_1.goals, e.supported g = true) ∧
      (∀ s, check_0630051f09c8_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_0630051f09c8_1.background = some s → e.identified s = true) :=
  linked_iff check_0630051f09c8_1 e
set_option maxRecDepth 4096 in
example : tests check_0630051f09c8_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《清东陵保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b024eff1a130c
原文节选
第一条（节选）　为加强清东陵的保护和管理，根据《中华人民共和国文物保护法》等有关法律、法规和《保护世界文化和自然遗产公约》，结合清东陵文物保护管理实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_6b15441ca0f6_1 : Rule :=
  ⟨["加强清东陵的保护和管理"], some "根据《中华人民共和国文物保护法》等有关法律、法规和《保护世界文化和自然遗产公约》", some "结合清东陵文物保护管理实际"⟩
theorem rule_6b15441ca0f6_1 (e : Review) :
    linked check_6b15441ca0f6_1 e = true ↔ e.sameVersion = true ∧ check_6b15441ca0f6_1.goals ≠ [] ∧
      (∀ g ∈ check_6b15441ca0f6_1.goals, e.supported g = true) ∧
      (∀ s, check_6b15441ca0f6_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_6b15441ca0f6_1.background = some s → e.identified s = true) :=
  linked_iff check_6b15441ca0f6_1 e
set_option maxRecDepth 4096 in
example : tests check_6b15441ca0f6_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
