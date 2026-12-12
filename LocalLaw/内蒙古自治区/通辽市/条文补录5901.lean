import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《通辽市住宅小区公共休闲场地用电安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056f7c19a7a52
原文节选
第三条（节选）　住宅小区公共休闲场地用电安全管理工作坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，遵循安全第一、预防为主、综合治理、源头管控、全程监管、权责明晰、多方协同的原则，
多项原则分项复核
-/
def check_e446fce4b36b_3 : Rule :=
  ⟨"住宅小区公共休闲场地用电安全管理工作坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，", "遵循", "安全第一", "预防为主", ["综合治理", "源头管控", "全程监管", "权责明晰", "多方协同"]⟩
theorem rule_e446fce4b36b_3 (e : Evidence) :
    review check_e446fce4b36b_3 e = .met ↔ confirmed check_e446fce4b36b_3 e :=
  met_iff check_e446fce4b36b_3 e
example : tests check_e446fce4b36b_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《通辽市城市行道树管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019dadad18bc01f7
原文节选
第三条（节选）　行道树管理工作坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，遵循以人为本、生态优先、因地制宜、科学规划、严格保护的原则，
多项原则分项复核
-/
def check_d6cce980cd24_3 : Rule :=
  ⟨"行道树管理工作坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，", "遵循", "以人为本", "生态优先", ["因地制宜", "科学规划", "严格保护"]⟩
theorem rule_d6cce980cd24_3 (e : Evidence) :
    review check_d6cce980cd24_3 e = .met ↔ confirmed check_d6cce980cd24_3 e :=
  met_iff check_d6cce980cd24_3 e
example : tests check_d6cce980cd24_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《通辽市早夜市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b494cc3bd17b5
原文节选
第三条（节选）　早夜市管理坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，遵循政府引导、市场运作、部门监管、属地管理、规范经营、便民利民的原则。
多项原则分项复核
-/
def check_ca1e47de9c90_3 : Rule :=
  ⟨"早夜市管理坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，", "遵循", "政府引导", "市场运作", ["部门监管", "属地管理", "规范经营", "便民利民"]⟩
theorem rule_ca1e47de9c90_3 (e : Evidence) :
    review check_ca1e47de9c90_3 e = .met ↔ confirmed check_ca1e47de9c90_3 e :=
  met_iff check_ca1e47de9c90_3 e
example : tests check_ca1e47de9c90_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《通辽市校外托管机构管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a29a343731138
原文节选
第三条（节选）　校外托管机构管理工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，遵循依法设置、规范管理、优化服务、确保安全的原则，
多项原则分项复核
-/
def check_de3ca5baed3b_3 : Rule :=
  ⟨"校外托管机构管理工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，", "遵循", "依法设置", "规范管理", ["优化服务", "确保安全"]⟩
theorem rule_de3ca5baed3b_3 (e : Evidence) :
    review check_de3ca5baed3b_3 e = .met ↔ confirmed check_de3ca5baed3b_3 e :=
  met_iff check_de3ca5baed3b_3 e
example : tests check_de3ca5baed3b_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《通辽市沙化土地治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05702cc15382d
原文节选
第三条（节选）　沙化土地治理坚持中国共产党的领导，贯彻习近平生态文明思想，以铸牢中华民族共同体意识为主线，坚持山水林田湖草沙一体化保护与修复，坚持预防为主、防治结合、合理利用、统一规划、因地制宜、因害设防、分类施策的原则。
多项原则分项复核
-/
def check_9fc27101db85_3 : Rule :=
  ⟨"沙化土地治理坚持中国共产党的领导，贯彻习近平生态文明思想，以铸牢中华民族共同体意识为主线，坚持山水林田湖草沙一体化保护与修复，", "坚持", "预防为主", "防治结合", ["合理利用", "统一规划", "因地制宜", "因害设防", "分类施策"]⟩
theorem rule_9fc27101db85_3 (e : Evidence) :
    review check_9fc27101db85_3 e = .met ↔ confirmed check_9fc27101db85_3 e :=
  met_iff check_9fc27101db85_3 e
example : tests check_9fc27101db85_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《通辽市移风易俗条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a641243e42e3d
原文节选
第三条（节选）　移风易俗工作应当坚持党的领导，坚持法治、德治、自治相结合，遵循依法依规、以人为本、因地制宜、系统推进的原则。
多项原则分项复核
-/
def check_bb92fda25d60_3 : Rule :=
  ⟨"移风易俗工作应当坚持党的领导，坚持法治、德治、自治相结合，", "遵循", "依法依规", "以人为本", ["因地制宜", "系统推进"]⟩
theorem rule_bb92fda25d60_3 (e : Evidence) :
    review check_bb92fda25d60_3 e = .met ↔ confirmed check_bb92fda25d60_3 e :=
  met_iff check_bb92fda25d60_3 e
example : tests check_bb92fda25d60_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《通辽市肉牛种源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a118ede9977f3b
原文节选
第三条（节选）　肉牛种源管理工作坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，遵循保护优先、全程溯源、科技支撑、高效利用、优化提升、依法管理的原则，
多项原则分项复核
-/
def check_0c2dd2b2e6f6_3 : Rule :=
  ⟨"肉牛种源管理工作坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，", "遵循", "保护优先", "全程溯源", ["科技支撑", "高效利用", "优化提升", "依法管理"]⟩
theorem rule_0c2dd2b2e6f6_3 (e : Evidence) :
    review check_0c2dd2b2e6f6_3 e = .met ↔ confirmed check_0c2dd2b2e6f6_3 e :=
  met_iff check_0c2dd2b2e6f6_3 e
example : tests check_0c2dd2b2e6f6_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《通辽市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05701f21d381b
原文节选
第四条（节选）　饮用水水源保护坚持中国共产党的领导，贯彻习近平生态文明思想，以铸牢中华民族共同体意识为主线，坚持科学规划、预防为主、生态优先、系统治理、属地管理、权责统一、确保安全的原则。
多项原则分项复核
-/
def check_93acefba464f_4 : Rule :=
  ⟨"饮用水水源保护坚持中国共产党的领导，贯彻习近平生态文明思想，以铸牢中华民族共同体意识为主线，", "坚持", "科学规划", "预防为主", ["生态优先", "系统治理", "属地管理", "权责统一", "确保安全"]⟩
theorem rule_93acefba464f_4 (e : Evidence) :
    review check_93acefba464f_4 e = .met ↔ confirmed check_93acefba464f_4 e :=
  met_iff check_93acefba464f_4 e
example : tests check_93acefba464f_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
