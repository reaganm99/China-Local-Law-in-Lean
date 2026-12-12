import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《保定市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ed013913f47e4
原文节选
第十四条（节选）　国家机关、企业事业单位和其他组织应当根据本单位工作特点组织开展工间（前）操等多种形式的健身活动。
遵照依据核对
-/
def check_1191758c33a3_14 : Rule := ⟨"国家机关、企业事业单位和其他组织", .source, "根据", "本单位工作特点", "组织开展工间（前）操等多种形式的健身活动"⟩
theorem rule_1191758c33a3_14 (e : Evidence) :
    review check_1191758c33a3_14 e = .met ↔ fulfilled check_1191758c33a3_14 e :=
  met_iff check_1191758c33a3_14 e
example : tests check_1191758c33a3_14 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《保定市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45bb7ae80965
原文节选
第十三条（节选）　相关部门应当根据普查情况，将具有保护价值的对象，
遵照依据核对
-/
def check_58cdca8ade8f_13 : Rule := ⟨"相关部门", .source, "根据", "普查情况", "将具有保护价值的对象"⟩
theorem rule_58cdca8ade8f_13 (e : Evidence) :
    review check_58cdca8ade8f_13 e = .met ↔ fulfilled check_58cdca8ade8f_13 e :=
  met_iff check_58cdca8ade8f_13 e
example : tests check_58cdca8ade8f_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《保定市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e14a486d92
原文节选
第十一条（节选）　编制城市绿地系统规划应当根据本地特点，利用现有的地形、地貌、植被、水体和历史文化遗址等自然人文条件，
遵照依据核对
-/
def check_c0c1300d0bb2_11 : Rule := ⟨"编制城市绿地系统规划", .source, "根据", "本地特点", "利用现有的地形、地貌、植被、水体和历史文化遗址等自然人文条件"⟩
theorem rule_c0c1300d0bb2_11 (e : Evidence) :
    review check_c0c1300d0bb2_11 e = .met ↔ fulfilled check_c0c1300d0bb2_11 e :=
  met_iff check_c0c1300d0bb2_11 e
example : tests check_c0c1300d0bb2_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《保定市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b118504177df1
原文节选
第三十二条（节选）　作业企业应当按照规定的时间、地点、方式收集和倾倒生活垃圾。
遵照依据核对
-/
def check_85481e54e05b_32 : Rule := ⟨"作业企业", .source, "按照", "规定的时间、地点、方式", "收集和倾倒生活垃圾"⟩
theorem rule_85481e54e05b_32 (e : Evidence) :
    review check_85481e54e05b_32 e = .met ↔ fulfilled check_85481e54e05b_32 e :=
  met_iff check_85481e54e05b_32 e
example : tests check_85481e54e05b_32 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《保定市禁牧条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172920741060ada
原文节选
第九条（节选）　山区禁牧应当与封山育林、森林防火及野生动物保护措施相结合。
结合关系核对
-/
def check_c6b513582776_9 : Rule := ⟨"山区禁牧", .relation, "与", "封山育林、森林防火及野生动物保护措施", "相结合"⟩
theorem rule_c6b513582776_9 (e : Evidence) :
    review check_c6b513582776_9 e = .met ↔ fulfilled check_c6b513582776_9 e :=
  met_iff check_c6b513582776_9 e
example : tests check_c6b513582776_9 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《保定市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117cee767d5e
原文节选
第十三条（节选）　教育、发展改革、自然资源和规划等部门应当按照职业教育产教融合的需求，加强区域内职业学校专业布局和服务定位整合优化，
遵照依据核对
-/
def check_47a37fefe171_13 : Rule := ⟨"教育、发展改革、自然资源和规划等部门", .source, "按照", "职业教育产教融合的需求", "加强区域内职业学校专业布局和服务定位整合优化"⟩
theorem rule_47a37fefe171_13 (e : Evidence) :
    review check_47a37fefe171_13 e = .met ↔ fulfilled check_47a37fefe171_13 e :=
  met_iff check_47a37fefe171_13 e
example : tests check_47a37fefe171_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
