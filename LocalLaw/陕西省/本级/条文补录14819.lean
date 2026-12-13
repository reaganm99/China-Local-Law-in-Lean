import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《陕西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e59cf724ac
原文节选
第五十二条（节选）　建设工程竣工后，设区的市、县（市）城乡规划主管部门应当自接到建设单位申请后二十个工作日内，对建设工程是否符合规划条件予以核实，并出具核实意见。
事项发生阶段核对
-/
def check_ec7ce2025d74_52 : Rule :=
  ⟨"建设工程竣工", .after, "设区的市、县（市）城乡规划主管部门", .duty, "自接到建设单位申请后二十个工作日内，对建设工程是否符合规划条件予以核实，并出具核实意见"⟩
theorem rule_ec7ce2025d74_52 (e : Evidence) :
    (review check_ec7ce2025d74_52 e = .missing ∨ review check_ec7ce2025d74_52 e = .prohibited) ↔
    conflict check_ec7ce2025d74_52 e := conflict_iff check_ec7ce2025d74_52 e
example : tests check_ec7ce2025d74_52 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .fulfilled] := by rfl

/- 《陕西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e59cf724ac
原文节选
第五十九条（节选）　依照《中华人民共和国城乡规划法》对单位处五十万元以上罚款和责令停业整顿、吊销资质证书的，对个人处五万元以上罚款的，应当告知当事人有要求举行听证的权利。
条件与规范方向核对
-/
def check_ec7ce2025d74_59 : Rule :=
  ⟨"依照《中华人民共和国城乡规划法》对单位处五十万元以上罚款和责令停业整顿、吊销资质证书的，对个人处五万元以上罚款", .condition, "", .duty, "告知当事人有要求举行听证的权利"⟩
theorem rule_ec7ce2025d74_59 (e : Evidence) :
    (review check_ec7ce2025d74_59 e = .missing ∨ review check_ec7ce2025d74_59 e = .prohibited) ↔
    conflict check_ec7ce2025d74_59 e := conflict_iff check_ec7ce2025d74_59 e
example : tests check_ec7ce2025d74_59 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《陕西省水工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165b1e9563112e5
原文节选
第三十一条（节选）　水行政主管部门或水工程管理单位在行使职权中违反法律、法规的，当事人可以依法提起诉讼；
条件与规范方向核对
-/
def check_7b5cea3799a4_31 : Rule :=
  ⟨"水行政主管部门或水工程管理单位在行使职权中违反法律、法规", .condition, "当事人", .option, "依法提起诉讼"⟩
theorem rule_7b5cea3799a4_31 (e : Evidence) :
    (review check_7b5cea3799a4_31 e = .missing ∨ review check_7b5cea3799a4_31 e = .prohibited) ↔
    conflict check_7b5cea3799a4_31 e := conflict_iff check_7b5cea3799a4_31 e
example : tests check_7b5cea3799a4_31 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

end LocalLaw.Supplement
