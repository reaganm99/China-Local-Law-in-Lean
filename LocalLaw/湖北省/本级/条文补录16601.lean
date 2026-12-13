import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《湖北省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a01816128d4630387
原文节选
第一条（节选）　为了传承和发展中医药，保障和促进中医药事业，振兴中医药产业，弘扬中医药文化，保护公众健康，根据《中华人民共和国中医药法》等法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_b4d0975baf0a_1 : Rule :=
  ⟨["传承和发展中医药，保障和促进中医药事业，振兴中医药产业，弘扬中医药文化，保护公众健康"], some "根据《中华人民共和国中医药法》等法律、行政法规", some "结合本省实际"⟩
theorem rule_b4d0975baf0a_1 (e : Review) :
    linked check_b4d0975baf0a_1 e = true ↔ e.sameVersion = true ∧ check_b4d0975baf0a_1.goals ≠ [] ∧
      (∀ g ∈ check_b4d0975baf0a_1.goals, e.supported g = true) ∧
      (∀ s, check_b4d0975baf0a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b4d0975baf0a_1.background = some s → e.identified s = true) :=
  linked_iff check_b4d0975baf0a_1 e
set_option maxRecDepth 4096 in
example : tests check_b4d0975baf0a_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《湖北省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a5dcb46cf05b7
原文节选
第一条（节选）　为了预防和制止家庭暴力，保护家庭成员的合法权益，维护平等、和睦、文明的家庭关系，弘扬和践行社会主义核心价值观，促进家庭和谐、社会稳定，根据《中华人民共和国反家庭暴力法》等法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_6a402c77fa88_1 : Rule :=
  ⟨["预防和制止家庭暴力，保护家庭成员的合法权益，维护平等、和睦、文明的家庭关系，弘扬和践行社会主义核心价值观，促进家庭和谐、社会稳定"], some "根据《中华人民共和国反家庭暴力法》等法律、行政法规", some "结合本省实际"⟩
theorem rule_6a402c77fa88_1 (e : Review) :
    linked check_6a402c77fa88_1 e = true ↔ e.sameVersion = true ∧ check_6a402c77fa88_1.goals ≠ [] ∧
      (∀ g ∈ check_6a402c77fa88_1.goals, e.supported g = true) ∧
      (∀ s, check_6a402c77fa88_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_6a402c77fa88_1.background = some s → e.identified s = true) :=
  linked_iff check_6a402c77fa88_1 e
set_option maxRecDepth 4096 in
example : tests check_6a402c77fa88_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《湖北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d84b9c457106d
原文节选
第一条（节选）　为了规范和加强征兵工作，根据《中华人民共和国兵役法》、《征兵工作条例》等法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_968c326561c4_1 : Rule :=
  ⟨["规范和加强征兵工作"], some "根据《中华人民共和国兵役法》、《征兵工作条例》等法律、行政法规", some "结合本省实际"⟩
theorem rule_968c326561c4_1 (e : Review) :
    linked check_968c326561c4_1 e = true ↔ e.sameVersion = true ∧ check_968c326561c4_1.goals ≠ [] ∧
      (∀ g ∈ check_968c326561c4_1.goals, e.supported g = true) ∧
      (∀ s, check_968c326561c4_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_968c326561c4_1.background = some s → e.identified s = true) :=
  linked_iff check_968c326561c4_1 e
set_option maxRecDepth 4096 in
example : tests check_968c326561c4_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《湖北省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ca66fa833557
原文节选
第一条（节选）　为了规范数据处理活动，保护数据权益，保障数据安全，促进数据流通利用，推动数字湖北建设，根据《中华人民共和国数据安全法》、《中华人民共和国网络安全法》、《中华人民共和国个人信息保护法》等法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_20f8718c0a5b_1 : Rule :=
  ⟨["规范数据处理活动，保护数据权益，保障数据安全，促进数据流通利用，推动数字湖北建设"], some "根据《中华人民共和国数据安全法》、《中华人民共和国网络安全法》、《中华人民共和国个人信息保护法》等法律、行政法规", some "结合本省实际"⟩
theorem rule_20f8718c0a5b_1 (e : Review) :
    linked check_20f8718c0a5b_1 e = true ↔ e.sameVersion = true ∧ check_20f8718c0a5b_1.goals ≠ [] ∧
      (∀ g ∈ check_20f8718c0a5b_1.goals, e.supported g = true) ∧
      (∀ s, check_20f8718c0a5b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_20f8718c0a5b_1.background = some s → e.identified s = true) :=
  linked_iff check_20f8718c0a5b_1 e
set_option maxRecDepth 4096 in
example : tests check_20f8718c0a5b_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《湖北省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040daffd3463a
原文节选
第一条（节选）　为了加强水利工程管理，保障水利工程安全运行，发挥水利工程的综合功能和效益，推进流域综合治理，促进经济社会高质量发展，根据《中华人民共和国水法》、《中华人民共和国防洪法》、《中华人民共和国长江保护法》等有关法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_8fea2cc63fca_1 : Rule :=
  ⟨["加强水利工程管理，保障水利工程安全运行，发挥水利工程的综合功能和效益，推进流域综合治理，促进经济社会高质量发展"], some "根据《中华人民共和国水法》、《中华人民共和国防洪法》、《中华人民共和国长江保护法》等有关法律、行政法规", some "结合本省实际"⟩
theorem rule_8fea2cc63fca_1 (e : Review) :
    linked check_8fea2cc63fca_1 e = true ↔ e.sameVersion = true ∧ check_8fea2cc63fca_1.goals ≠ [] ∧
      (∀ g ∈ check_8fea2cc63fca_1.goals, e.supported g = true) ∧
      (∀ s, check_8fea2cc63fca_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_8fea2cc63fca_1.background = some s → e.identified s = true) :=
  linked_iff check_8fea2cc63fca_1 e
set_option maxRecDepth 4096 in
example : tests check_8fea2cc63fca_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《湖北省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181612496c80336
原文节选
第一条（节选）　为了加强药品监督管理，保证药品质量，保障用药安全有效，维护公众身体健康和用药的合法权益，根据《中华人民共和国药品管理法》、《中华人民共和国药品管理法实施条例》等法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_85d358200c7f_1 : Rule :=
  ⟨["加强药品监督管理，保证药品质量，保障用药安全有效，维护公众身体健康和用药的合法权益"], some "根据《中华人民共和国药品管理法》、《中华人民共和国药品管理法实施条例》等法律、行政法规", some "结合本省实际"⟩
theorem rule_85d358200c7f_1 (e : Review) :
    linked check_85d358200c7f_1 e = true ↔ e.sameVersion = true ∧ check_85d358200c7f_1.goals ≠ [] ∧
      (∀ g ∈ check_85d358200c7f_1.goals, e.supported g = true) ∧
      (∀ s, check_85d358200c7f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_85d358200c7f_1.background = some s → e.identified s = true) :=
  linked_iff check_85d358200c7f_1 e
set_option maxRecDepth 4096 in
example : tests check_85d358200c7f_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
