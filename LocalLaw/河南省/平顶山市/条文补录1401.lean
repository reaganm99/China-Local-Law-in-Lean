import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《平顶山市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d169fa0e63c03
原文节选
第十条（节选）　保护发展规划应当符合乡镇国土空间规划，
规划方案核对
-/
def check_de5ed7ab6582_10 : Rule := ⟨.planning, "保护发展规划", "符合", "乡镇国土空间规划", []⟩
theorem rule_de5ed7ab6582_10 (e : Evidence) :
    review check_de5ed7ab6582_10 e = .unmet ↔ gap check_de5ed7ab6582_10 e :=
  gap_iff check_de5ed7ab6582_10 e
example : tests check_de5ed7ab6582_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《平顶山市农村自建住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101945d94fc3e57b4
原文节选
第三条（节选）　农村自建住房应当坚持规划先行、集约节约、因地制宜、风貌协调、安全适用的原则。
并列原则核对
-/
def check_c797a636dfcc_3 : Rule := ⟨.principles, "农村自建住房", "坚持", "规划先行", ["集约节约", "因地制宜", "风貌协调", "安全适用"]⟩
theorem rule_c797a636dfcc_3 (e : Evidence) :
    review check_c797a636dfcc_3 e = .unmet ↔ gap check_c797a636dfcc_3 e :=
  gap_iff check_c797a636dfcc_3 e
example : tests check_c797a636dfcc_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《平顶山市农村自建住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101945d94fc3e57b4
原文节选
第九条（节选）　村民自建住房应当符合村庄规划。
规划方案核对
-/
def check_c797a636dfcc_9 : Rule := ⟨.planning, "村民自建住房", "符合", "村庄规划", []⟩
theorem rule_c797a636dfcc_9 (e : Evidence) :
    review check_c797a636dfcc_9 e = .unmet ↔ gap check_c797a636dfcc_9 e :=
  gap_iff check_c797a636dfcc_9 e
example : tests check_c797a636dfcc_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《平顶山市城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb12e2008451f
原文节选
第十条（节选）　在规划区内进行建设活动，应当遵守城乡规划、土地管理、自然资源和环境保护等法律、法规的规定。
规定要求核对
-/
def check_fc9e81568cf3_10 : Rule := ⟨.provisions, "在规划区内进行建设活动，", "遵守", "城乡规划、土地管理、自然资源和环境保护等法律、法规的规定", []⟩
theorem rule_fc9e81568cf3_10 (e : Evidence) :
    review check_fc9e81568cf3_10 e = .unmet ↔ gap check_fc9e81568cf3_10 e :=
  gap_iff check_fc9e81568cf3_10 e
example : tests check_fc9e81568cf3_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《平顶山市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e94d900544
原文节选
第四条（节选）　城市公共汽车客运应当遵循政府主导、统筹规划、优先发展、安全可靠、智能环保、方便群众的原则。
并列原则核对
-/
def check_010104d99d63_4 : Rule := ⟨.principles, "城市公共汽车客运", "遵循", "政府主导", ["统筹规划", "优先发展", "安全可靠", "智能环保", "方便群众"]⟩
theorem rule_010104d99d63_4 (e : Evidence) :
    review check_010104d99d63_4 e = .unmet ↔ gap check_010104d99d63_4 e :=
  gap_iff check_010104d99d63_4 e
example : tests check_010104d99d63_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《平顶山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bef5cec187d
原文节选
第十一条（节选）　安装空调外机、防盗网等设施设备，应当符合国家和省、市城市容貌标准。
标准规范核对
-/
def check_f98936faa82b_11 : Rule := ⟨.technical, "安装空调外机、防盗网等设施设备，", "符合", "国家和省、市城市容貌标准", []⟩
theorem rule_f98936faa82b_11 (e : Evidence) :
    review check_f98936faa82b_11 e = .unmet ↔ gap check_f98936faa82b_11 e :=
  gap_iff check_f98936faa82b_11 e
example : tests check_f98936faa82b_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《平顶山市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bec9e1249c1
原文节选
第三条（节选）　节约用水工作应当坚持统筹规划、总量控制、优化配置、高效利用、因地制宜的原则，
并列原则核对
-/
def check_e66fd5f03f7b_3 : Rule := ⟨.principles, "节约用水工作", "坚持", "统筹规划", ["总量控制", "优化配置", "高效利用", "因地制宜"]⟩
theorem rule_e66fd5f03f7b_3 (e : Evidence) :
    review check_e66fd5f03f7b_3 e = .unmet ↔ gap check_e66fd5f03f7b_3 e :=
  gap_iff check_e66fd5f03f7b_3 e
example : tests check_e66fd5f03f7b_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《平顶山市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bec9e1249c1
原文节选
第八条（节选）　编制节约用水规划应当坚持减少水资源消耗、优先利用地表水、限制开采地下水、鼓励科学利用非常规水源的原则。
并列原则核对
-/
def check_e66fd5f03f7b_8 : Rule := ⟨.principles, "编制节约用水规划", "坚持", "减少水资源消耗", ["优先利用地表水", "限制开采地下水", "鼓励科学利用非常规水源"]⟩
theorem rule_e66fd5f03f7b_8 (e : Evidence) :
    review check_e66fd5f03f7b_8 e = .unmet ↔ gap check_e66fd5f03f7b_8 e :=
  gap_iff check_e66fd5f03f7b_8 e
example : tests check_e66fd5f03f7b_8 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
