import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《黔西南布依族苗族自治州万峰湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06648e098173a
原文节选
第一条（节选）　为了加强对万峰湖生态环境保护，贯彻“绿水青山就是金山银山”理念，筑牢珠江上游生态屏障，推进生态文明建设出新绩，合理开发利用资源，促进经济社会高质量发展，根据《中华人民共和国生态环境法典》、《中华人民共和国渔业法》等法律、法规和有关规定，结合黔西南州实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_aa39033faa96_1 : Rule :=
  ⟨["加强对万峰湖生态环境保护", "贯彻“绿水青山就是金山银山”理念", "筑牢珠江上游生态屏障", "推进生态文明建设出新绩", "合理开发利用资源", "促进经济社会高质量发展"], some "根据《中华人民共和国生态环境法典》、《中华人民共和国渔业法》等法律、法规和有关规定", some "结合黔西南州实际"⟩
theorem rule_aa39033faa96_1 (e : Review) :
    linked check_aa39033faa96_1 e = true ↔ e.sameVersion = true ∧ check_aa39033faa96_1.goals ≠ [] ∧
      (∀ g ∈ check_aa39033faa96_1.goals, e.supported g = true) ∧
      (∀ s, check_aa39033faa96_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_aa39033faa96_1.background = some s → e.identified s = true) :=
  linked_iff check_aa39033faa96_1 e
set_option maxRecDepth 4096 in
example : tests check_aa39033faa96_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《黔西南布依族苗族自治州农民工人身损害救助服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193bf345a8a13f0
原文节选
第一条（节选）　为了保障遭受人身损害的农民工依法获得救助服务，维护农民工合法权益，加强和创新基层治理，促进社会和谐稳定，根据《中华人民共和国民法典》《中华人民共和国劳动法》等法律、法规的规定，结合自治州实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_f4e25d1c64d6_1 : Rule :=
  ⟨["保障遭受人身损害的农民工依法获得救助服务", "维护农民工合法权益", "加强和创新基层治理", "促进社会和谐稳定"], some "根据《中华人民共和国民法典》《中华人民共和国劳动法》等法律、法规的规定", some "结合自治州实际"⟩
theorem rule_f4e25d1c64d6_1 (e : Review) :
    linked check_f4e25d1c64d6_1 e = true ↔ e.sameVersion = true ∧ check_f4e25d1c64d6_1.goals ≠ [] ∧
      (∀ g ∈ check_f4e25d1c64d6_1.goals, e.supported g = true) ∧
      (∀ s, check_f4e25d1c64d6_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f4e25d1c64d6_1.background = some s → e.identified s = true) :=
  linked_iff check_f4e25d1c64d6_1 e
set_option maxRecDepth 4096 in
example : tests check_f4e25d1c64d6_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《黔西南布依族苗族自治州反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401990985a72a5500
原文节选
第一条（节选）　为了防止餐饮浪费，保障粮食安全，培育厉行节约、反对浪费的社会风尚，弘扬中华民族勤俭节约的传统美德，践行社会主义核心价值观，根据《中华人民共和国反食品浪费法》、《中华人民共和国粮食安全保障法》等法律、法规的有关规定，结合自治州实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_5ecfb808a05d_1 : Rule :=
  ⟨["防止餐饮浪费", "保障粮食安全", "培育厉行节约、反对浪费的社会风尚", "弘扬中华民族勤俭节约的传统美德", "践行社会主义核心价值观"], some "根据《中华人民共和国反食品浪费法》、《中华人民共和国粮食安全保障法》等法律、法规的有关规定", some "结合自治州实际"⟩
theorem rule_5ecfb808a05d_1 (e : Review) :
    linked check_5ecfb808a05d_1 e = true ↔ e.sameVersion = true ∧ check_5ecfb808a05d_1.goals ≠ [] ∧
      (∀ g ∈ check_5ecfb808a05d_1.goals, e.supported g = true) ∧
      (∀ s, check_5ecfb808a05d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_5ecfb808a05d_1.background = some s → e.identified s = true) :=
  linked_iff check_5ecfb808a05d_1 e
set_option maxRecDepth 4096 in
example : tests check_5ecfb808a05d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
