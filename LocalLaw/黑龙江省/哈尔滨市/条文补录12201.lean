import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《哈尔滨市冰雪运动及冰雪运动产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85bce1ac3872
原文节选
第一条（节选）　为了践行“冰天雪地也是金山银山”理念，促进本市冰雪运动及冰雪运动产业高质量发展，发挥“中国现代冰雪运动发源地”的优势，进一步打造中国新时代冰雪运动引领示范地，助力冰雪文化和冰雪经济成为本市高质量发展的新动能和对外开放的新纽带，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_f34730251f66_1 : Rule :=
  ⟨["践行“冰天雪地也是金山银山”理念", "促进本市冰雪运动及冰雪运动产业高质量发展", "发挥“中国现代冰雪运动发源地”的优势", "进一步打造中国新时代冰雪运动引领示范地", "助力冰雪文化和冰雪经济成为本市高质量发展的新动能和对外开放的新纽带"], some "根据有关法律、法规", some "结合本市实际"⟩
theorem rule_f34730251f66_1 (e : Review) :
    linked check_f34730251f66_1 e = true ↔ e.sameVersion = true ∧ check_f34730251f66_1.goals ≠ [] ∧
      (∀ g ∈ check_f34730251f66_1.goals, e.supported g = true) ∧
      (∀ s, check_f34730251f66_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f34730251f66_1.background = some s → e.identified s = true) :=
  linked_iff check_f34730251f66_1 e
set_option maxRecDepth 4096 in
example : tests check_f34730251f66_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《哈尔滨市建筑市场管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287596b2337c
原文节选
第一条（节选）　为了加强建筑市场管理，维护建筑市场秩序，创造规范诚信的建筑市场环境，保障当事人合法权益，促进建筑业健康发展,根据《中华人民共和国建筑法》、《中华人民共和国招标投标法》等有关法律、法规的规定，结合本市实际，制定本规定。
制定目的与依据及本地背景核对
-/
def check_8b7cb6ae18ec_1 : Rule :=
  ⟨["加强建筑市场管理", "维护建筑市场秩序", "创造规范诚信的建筑市场环境", "保障当事人合法权益", "促进建筑业健康发展"], some "根据《中华人民共和国建筑法》、《中华人民共和国招标投标法》等有关法律、法规的规定", some "结合本市实际"⟩
theorem rule_8b7cb6ae18ec_1 (e : Review) :
    linked check_8b7cb6ae18ec_1 e = true ↔ e.sameVersion = true ∧ check_8b7cb6ae18ec_1.goals ≠ [] ∧
      (∀ g ∈ check_8b7cb6ae18ec_1.goals, e.supported g = true) ∧
      (∀ s, check_8b7cb6ae18ec_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_8b7cb6ae18ec_1.background = some s → e.identified s = true) :=
  linked_iff check_8b7cb6ae18ec_1 e
set_option maxRecDepth 4096 in
example : tests check_8b7cb6ae18ec_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
