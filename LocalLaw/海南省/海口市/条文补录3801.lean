import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《海口市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176888b79460748
原文节选
第三条（节选）　养犬管理应当遵循管理与服务相结合、政府部门监管与基层组织参与相结合、养犬人自律与社会公众监督相结合的原则。
原则适用核对
-/
def check_46551f9efa12_3 : Rule := ⟨"养犬管理", none, .principle, "管理与服务相结合、政府部门监管与基层组织参与相结合、养犬人自律与社会公众监督相结合的原则",
    "管理与服务相结合、政府部门监管与基层组织参与相结合、养犬人自律与社会公众监督相结合的原则", [], none⟩
theorem rule_46551f9efa12_3 (e : Evidence) :
    review check_46551f9efa12_3 e = .unmet ↔ gap check_46551f9efa12_3 e :=
  gap_iff check_46551f9efa12_3 e
example : tests check_46551f9efa12_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《海口市房地产中介服务管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b26a28b4e15b7
原文节选
第二条（节选）　在本市行政区域内从事房地产咨询、经纪中介服务活动，应当遵守本办法。
遵守执行核对
-/
def check_30a32e3b248e_2 : Rule := ⟨"在本市行政区域内从事房地产咨询、经纪中介服务活动，", some "本市行政区域内", .observe, "本办法",
    "本办法", [], none⟩
theorem rule_30a32e3b248e_2 (e : Evidence) :
    review check_30a32e3b248e_2 e = .unmet ↔ gap check_30a32e3b248e_2 e :=
  gap_iff check_30a32e3b248e_2 e
example : tests check_30a32e3b248e_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《海口市扬尘污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803a66ab424a23
原文节选
第二十六条（节选）　市政管理、园林和环境卫生管理、住房和城乡建设、交通运输和港航管理、自然资源和规划等有关部门和相关单位，应当根据市人民政府发布的大气污染预警等级和应急预案，采取停止施工、运输施工物料、采矿等扬尘管理控制应急措施。
办理依据核对
-/
def check_11e05a88ce23_26 : Rule := ⟨"市政管理、园林和环境卫生管理、住房和城乡建设、交通运输和港航管理、自然资源和规划等有关部门和相关单位，", none, .basedOn, "市人民政府发布的大气污染预警等级和应急预案",
    "市人民政府发布的大气污染预警等级和应急预案", [], some "采取停止施工、运输施工物料、采矿等扬尘管理控制应急措施"⟩
theorem rule_11e05a88ce23_26 (e : Evidence) :
    review check_11e05a88ce23_26 e = .unmet ↔ gap check_11e05a88ce23_26 e :=
  gap_iff check_11e05a88ce23_26 e
example : tests check_11e05a88ce23_26 =
    [.pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《海口市革命历史文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665add2053d7a
原文节选
第五条（节选）　教育、住房和城乡建设、自然资源和规划、财政、档案、地方史志等主管部门，应当按照各自职责做好革命历史文化以及革命历史文化遗存的保护、传承、管理和利用等相关工作。
依规办理核对
-/
def check_b695aa2c037e_5 : Rule := ⟨"教育、住房和城乡建设、自然资源和规划、财政、档案、地方史志等主管部门，", none, .applyRule, "各自职责",
    "各自职责", [], some "做好革命历史文化以及革命历史文化遗存的保护、传承、管理和利用等相关工作"⟩
theorem rule_b695aa2c037e_5 (e : Evidence) :
    review check_b695aa2c037e_5 e = .unmet ↔ gap check_b695aa2c037e_5 e :=
  gap_iff check_b695aa2c037e_5 e
example : tests check_b695aa2c037e_5 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
