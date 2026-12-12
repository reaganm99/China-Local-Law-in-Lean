import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《乌海市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816bb0b2ea26aa
原文节选
第十条（节选）　物业管理区域应当遵循规划先行、功能完善、便民利民的原则，
多项原则分项复核
-/
def check_c3302dcfc62a_10 : Rule :=
  ⟨"物业管理区域应当", "遵循", "规划先行", "功能完善", ["便民利民"]⟩
theorem rule_c3302dcfc62a_10 (e : Evidence) :
    review check_c3302dcfc62a_10 e = .met ↔ confirmed check_c3302dcfc62a_10 e :=
  met_iff check_c3302dcfc62a_10 e
example : tests check_c3302dcfc62a_10 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《乌海市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0573abf017fb8
原文节选
第三条（节选）　地下水保护坚持中国共产党的领导，贯彻习近平生态文明思想，以铸牢中华民族共同体意识为主线，坚持以水定城、以水定地、以水定人、以水定产，坚持统筹规划、节水优先、高效利用、系统治理的原则。
多项原则分项复核
-/
def check_219fd1f3191a_3 : Rule :=
  ⟨"地下水保护坚持中国共产党的领导，贯彻习近平生态文明思想，以铸牢中华民族共同体意识为主线，坚持以水定城、以水定地、以水定人、以水定产，", "坚持", "统筹规划", "节水优先", ["高效利用", "系统治理"]⟩
theorem rule_219fd1f3191a_3 (e : Evidence) :
    review check_219fd1f3191a_3 e = .met ↔ confirmed check_219fd1f3191a_3 e :=
  met_iff check_219fd1f3191a_3 e
example : tests check_219fd1f3191a_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《乌海市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194009c94800eb5
原文节选
第四条（节选）　城市综合管理应当遵循以人为本、依法治理、源头治理、权责一致、协调创新、部门联动的原则。
多项原则分项复核
-/
def check_86381279d0c8_4 : Rule :=
  ⟨"城市综合管理应当", "遵循", "以人为本", "依法治理", ["源头治理", "权责一致", "协调创新", "部门联动"]⟩
theorem rule_86381279d0c8_4 (e : Evidence) :
    review check_86381279d0c8_4 e = .met ↔ confirmed check_86381279d0c8_4 e :=
  met_iff check_86381279d0c8_4 e
example : tests check_86381279d0c8_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《乌海市海勃湾生态涵养区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05735603b4a95
原文节选
第三条（节选）　海勃湾生态涵养区保护坚持中国共产党的领导，贯彻习近平生态文明思想，以铸牢中华民族共同体意识为主线，坚持统筹规划、生态优先、系统治理、合理利用、绿色发展的原则。
多项原则分项复核
-/
def check_c28a15f0abe8_3 : Rule :=
  ⟨"海勃湾生态涵养区保护坚持中国共产党的领导，贯彻习近平生态文明思想，以铸牢中华民族共同体意识为主线，", "坚持", "统筹规划", "生态优先", ["系统治理", "合理利用", "绿色发展"]⟩
theorem rule_c28a15f0abe8_3 (e : Evidence) :
    review check_c28a15f0abe8_3 e = .met ↔ confirmed check_c28a15f0abe8_3 e :=
  met_iff check_c28a15f0abe8_3 e
example : tests check_c28a15f0abe8_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《乌海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187c065728c629a
原文节选
第三条（节选）　节约用水工作遵循节水优先、统筹规划、总量控制、定额管理、合理配置、全程监管、高效利用的原则，
多项原则分项复核
-/
def check_8e3948ef8961_3 : Rule :=
  ⟨"节约用水工作", "遵循", "节水优先", "统筹规划", ["总量控制", "定额管理", "合理配置", "全程监管", "高效利用"]⟩
theorem rule_8e3948ef8961_3 (e : Evidence) :
    review check_8e3948ef8961_3 e = .met ↔ confirmed check_8e3948ef8961_3 e :=
  met_iff check_8e3948ef8961_3 e
example : tests check_8e3948ef8961_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《乌海市黄河河道保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197beda16321e78
原文节选
第三条（节选）　黄河河道保护和管理工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，遵循自然规律，坚持生态优先、系统治理、统筹兼顾、合理利用的原则。
多项原则分项复核
-/
def check_913cf19ad073_3 : Rule :=
  ⟨"黄河河道保护和管理工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，遵循自然规律，", "坚持", "生态优先", "系统治理", ["统筹兼顾", "合理利用"]⟩
theorem rule_913cf19ad073_3 (e : Evidence) :
    review check_913cf19ad073_3 e = .met ↔ confirmed check_913cf19ad073_3 e :=
  met_iff check_913cf19ad073_3 e
example : tests check_913cf19ad073_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
