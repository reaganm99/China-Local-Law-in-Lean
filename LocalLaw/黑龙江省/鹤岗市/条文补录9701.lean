import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《鹤岗市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a361a0684b2a
原文节选
第八条（节选）　地方立法应当倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设。
应为事项正反记录核对
-/
def check_b2cfa1cf6481_8 : Rule :=
  ⟨"地方立法", .duty, "倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设"⟩
theorem rule_b2cfa1cf6481_8 (e : Evidence) :
    (review check_b2cfa1cf6481_8 e = present check_b2cfa1cf6481_8.mode ↔ eligible check_b2cfa1cf6481_8 e ∧
      e.confirms check_b2cfa1cf6481_8.conduct = .yes ∧ e.refutes check_b2cfa1cf6481_8.conduct = .no) ∧
    (review check_b2cfa1cf6481_8 e = absent check_b2cfa1cf6481_8.mode ↔ eligible check_b2cfa1cf6481_8 e ∧
      e.confirms check_b2cfa1cf6481_8.conduct = .no ∧ e.refutes check_b2cfa1cf6481_8.conduct = .yes) ∧
    (review check_b2cfa1cf6481_8 e = .conflict ↔ eligible check_b2cfa1cf6481_8 e ∧
      e.confirms check_b2cfa1cf6481_8.conduct = .yes ∧ e.refutes check_b2cfa1cf6481_8.conduct = .yes) :=
  outcomes check_b2cfa1cf6481_8 e
example : tests check_b2cfa1cf6481_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《鹤岗市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a361a0684b2a
原文节选
第六十二条（节选）　地方性法规被修改的，应当公布新的地方性法规文本。
应为事项正反记录核对
-/
def check_b2cfa1cf6481_62 : Rule :=
  ⟨"地方性法规被修改的，", .duty, "公布新的地方性法规文本"⟩
theorem rule_b2cfa1cf6481_62 (e : Evidence) :
    (review check_b2cfa1cf6481_62 e = present check_b2cfa1cf6481_62.mode ↔ eligible check_b2cfa1cf6481_62 e ∧
      e.confirms check_b2cfa1cf6481_62.conduct = .yes ∧ e.refutes check_b2cfa1cf6481_62.conduct = .no) ∧
    (review check_b2cfa1cf6481_62 e = absent check_b2cfa1cf6481_62.mode ↔ eligible check_b2cfa1cf6481_62 e ∧
      e.confirms check_b2cfa1cf6481_62.conduct = .no ∧ e.refutes check_b2cfa1cf6481_62.conduct = .yes) ∧
    (review check_b2cfa1cf6481_62 e = .conflict ↔ eligible check_b2cfa1cf6481_62 e ∧
      e.confirms check_b2cfa1cf6481_62.conduct = .yes ∧ e.refutes check_b2cfa1cf6481_62.conduct = .yes) :=
  outcomes check_b2cfa1cf6481_62 e
example : tests check_b2cfa1cf6481_62 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《鹤岗市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91e5303770fd
原文节选
第二十条（节选）　各类标志标牌设置应当符合公共信息标志标准化的要求，文字和图形符合标准，内容明确清晰。
应为事项正反记录核对
-/
def check_2908e4d3bf54_20 : Rule :=
  ⟨"各类标志标牌设置", .duty, "符合公共信息标志标准化的要求，文字和图形符合标准，内容明确清晰"⟩
theorem rule_2908e4d3bf54_20 (e : Evidence) :
    (review check_2908e4d3bf54_20 e = present check_2908e4d3bf54_20.mode ↔ eligible check_2908e4d3bf54_20 e ∧
      e.confirms check_2908e4d3bf54_20.conduct = .yes ∧ e.refutes check_2908e4d3bf54_20.conduct = .no) ∧
    (review check_2908e4d3bf54_20 e = absent check_2908e4d3bf54_20.mode ↔ eligible check_2908e4d3bf54_20 e ∧
      e.confirms check_2908e4d3bf54_20.conduct = .no ∧ e.refutes check_2908e4d3bf54_20.conduct = .yes) ∧
    (review check_2908e4d3bf54_20 e = .conflict ↔ eligible check_2908e4d3bf54_20 e ∧
      e.confirms check_2908e4d3bf54_20.conduct = .yes ∧ e.refutes check_2908e4d3bf54_20.conduct = .yes) :=
  outcomes check_2908e4d3bf54_20 e
example : tests check_2908e4d3bf54_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《鹤岗市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164ac4a60c60487
原文节选
第二十七条（节选）　在文物保护区、风景名胜区、水源保护区、生态保护区和教育、体育、卫生、文化、交通、水利、园林绿化等用地范围内，不得建设与用地功能无关的建设项目。
禁止事项正反记录核对
-/
def check_f83da281729f_27 : Rule :=
  ⟨"在文物保护区、风景名胜区、水源保护区、生态保护区和教育、体育、卫生、文化、交通、水利、园林绿化等用地范围内，", .ban, "建设与用地功能无关的建设项目"⟩
theorem rule_f83da281729f_27 (e : Evidence) :
    (review check_f83da281729f_27 e = present check_f83da281729f_27.mode ↔ eligible check_f83da281729f_27 e ∧
      e.confirms check_f83da281729f_27.conduct = .yes ∧ e.refutes check_f83da281729f_27.conduct = .no) ∧
    (review check_f83da281729f_27 e = absent check_f83da281729f_27.mode ↔ eligible check_f83da281729f_27 e ∧
      e.confirms check_f83da281729f_27.conduct = .no ∧ e.refutes check_f83da281729f_27.conduct = .yes) ∧
    (review check_f83da281729f_27 e = .conflict ↔ eligible check_f83da281729f_27 e ∧
      e.confirms check_f83da281729f_27.conduct = .yes ∧ e.refutes check_f83da281729f_27.conduct = .yes) :=
  outcomes check_f83da281729f_27 e
example : tests check_f83da281729f_27 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《鹤岗市城市公共厕所管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d403630a3aa6
原文节选
第二十二条（节选）　从事城市公厕管理的单位或者人员，应当文明服务，遵守城市公厕管理相关规定和合同约定，做好城市公厕管理服务工作。
应为事项正反记录核对
-/
def check_1f9db7944e8a_22 : Rule :=
  ⟨"从事城市公厕管理的单位或者人员，", .duty, "文明服务，遵守城市公厕管理相关规定和合同约定，做好城市公厕管理服务工作"⟩
theorem rule_1f9db7944e8a_22 (e : Evidence) :
    (review check_1f9db7944e8a_22 e = present check_1f9db7944e8a_22.mode ↔ eligible check_1f9db7944e8a_22 e ∧
      e.confirms check_1f9db7944e8a_22.conduct = .yes ∧ e.refutes check_1f9db7944e8a_22.conduct = .no) ∧
    (review check_1f9db7944e8a_22 e = absent check_1f9db7944e8a_22.mode ↔ eligible check_1f9db7944e8a_22 e ∧
      e.confirms check_1f9db7944e8a_22.conduct = .no ∧ e.refutes check_1f9db7944e8a_22.conduct = .yes) ∧
    (review check_1f9db7944e8a_22 e = .conflict ↔ eligible check_1f9db7944e8a_22 e ∧
      e.confirms check_1f9db7944e8a_22.conduct = .yes ∧ e.refutes check_1f9db7944e8a_22.conduct = .yes) :=
  outcomes check_1f9db7944e8a_22 e
example : tests check_1f9db7944e8a_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
