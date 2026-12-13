import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《恩施土家族苗族自治州传统村落和民族村寨保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e00b6e16c30
原文节选
第一条（节选）　为了保护和利用传统村落、民族村寨，维护村（居）民合法权益，传承弘扬优秀传统文化，推动绿色低碳发展，推进乡村振兴，根据《中华人民共和国文物保护法》、《中华人民共和国非物质文化遗产法》等法律、法规的规定，结合本州实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_d877b82cdf5d_1 : Rule :=
  ⟨["保护和利用传统村落、民族村寨", "维护村（居）民合法权益", "传承弘扬优秀传统文化", "推动绿色低碳发展", "推进乡村振兴"], some "根据《中华人民共和国文物保护法》、《中华人民共和国非物质文化遗产法》等法律、法规的规定", some "结合本州实际"⟩
theorem rule_d877b82cdf5d_1 (e : Review) :
    linked check_d877b82cdf5d_1 e = true ↔ e.sameVersion = true ∧ check_d877b82cdf5d_1.goals ≠ [] ∧
      (∀ g ∈ check_d877b82cdf5d_1.goals, e.supported g = true) ∧
      (∀ s, check_d877b82cdf5d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d877b82cdf5d_1.background = some s → e.identified s = true) :=
  linked_iff check_d877b82cdf5d_1 e
set_option maxRecDepth 4096 in
example : tests check_d877b82cdf5d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《恩施土家族苗族自治州实施《湖北省促进茶产业发展条例》办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f93d8621b0d9e
原文节选
第一条（节选）　为了促进茶产业高质量发展，根据《湖北省促进茶产业发展条例》，结合本州实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_da81aaf6bfe0_1 : Rule :=
  ⟨["促进茶产业高质量发展"], some "根据《湖北省促进茶产业发展条例》", some "结合本州实际"⟩
theorem rule_da81aaf6bfe0_1 (e : Review) :
    linked check_da81aaf6bfe0_1 e = true ↔ e.sameVersion = true ∧ check_da81aaf6bfe0_1.goals ≠ [] ∧
      (∀ g ∈ check_da81aaf6bfe0_1.goals, e.supported g = true) ∧
      (∀ s, check_da81aaf6bfe0_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_da81aaf6bfe0_1.background = some s → e.identified s = true) :=
  linked_iff check_da81aaf6bfe0_1 e
set_option maxRecDepth 4096 in
example : tests check_da81aaf6bfe0_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《恩施土家族苗族自治州硒资源保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e00fcd44961
原文节选
第一条（节选）　为了保护与利用硒资源，根据《中华人民共和国生态环境法典》、《中华人民共和国矿产资源法》、《湖北省自主创新促进条例》等法律法规的规定，结合本州实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_8aceb647e993_1 : Rule :=
  ⟨["保护与利用硒资源"], some "根据《中华人民共和国生态环境法典》、《中华人民共和国矿产资源法》、《湖北省自主创新促进条例》等法律法规的规定", some "结合本州实际"⟩
theorem rule_8aceb647e993_1 (e : Review) :
    linked check_8aceb647e993_1 e = true ↔ e.sameVersion = true ∧ check_8aceb647e993_1.goals ≠ [] ∧
      (∀ g ∈ check_8aceb647e993_1.goals, e.supported g = true) ∧
      (∀ s, check_8aceb647e993_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_8aceb647e993_1.background = some s → e.identified s = true) :=
  linked_iff check_8aceb647e993_1 e
set_option maxRecDepth 4096 in
example : tests check_8aceb647e993_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《恩施土家族苗族自治州酉水河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e017d586c51
原文节选
第一条（节选）　为了加强酉水河保护，防治河流污染和生态破坏，推进绿色低碳发展，建设生态文明，根据《中华人民共和国生态环境法典》、《中华人民共和国长江保护法》等法律法规的规定，结合本州实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_7d43e321c21c_1 : Rule :=
  ⟨["加强酉水河保护", "防治河流污染和生态破坏", "推进绿色低碳发展", "建设生态文明"], some "根据《中华人民共和国生态环境法典》、《中华人民共和国长江保护法》等法律法规的规定", some "结合本州实际"⟩
theorem rule_7d43e321c21c_1 (e : Review) :
    linked check_7d43e321c21c_1 e = true ↔ e.sameVersion = true ∧ check_7d43e321c21c_1.goals ≠ [] ∧
      (∀ g ∈ check_7d43e321c21c_1.goals, e.supported g = true) ∧
      (∀ s, check_7d43e321c21c_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_7d43e321c21c_1.background = some s → e.identified s = true) :=
  linked_iff check_7d43e321c21c_1 e
set_option maxRecDepth 4096 in
example : tests check_7d43e321c21c_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《恩施土家族苗族自治州饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e013e446c47
原文节选
第一条（节选）　为了加强饮用水水源地保护，保障饮用水安全，维护公众身体健康与生命安全，推进生态文明建设，根据《中华人民共和国生态环境法典》、《中华人民共和国长江保护法》、《湖北省清江流域水生态环境保护条例》等法律法规的规定，结合本州实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_ed6b243ef825_1 : Rule :=
  ⟨["加强饮用水水源地保护", "保障饮用水安全", "维护公众身体健康与生命安全", "推进生态文明建设"], some "根据《中华人民共和国生态环境法典》、《中华人民共和国长江保护法》、《湖北省清江流域水生态环境保护条例》等法律法规的规定", some "结合本州实际"⟩
theorem rule_ed6b243ef825_1 (e : Review) :
    linked check_ed6b243ef825_1 e = true ↔ e.sameVersion = true ∧ check_ed6b243ef825_1.goals ≠ [] ∧
      (∀ g ∈ check_ed6b243ef825_1.goals, e.supported g = true) ∧
      (∀ s, check_ed6b243ef825_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ed6b243ef825_1.background = some s → e.identified s = true) :=
  linked_iff check_ed6b243ef825_1 e
set_option maxRecDepth 4096 in
example : tests check_ed6b243ef825_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
