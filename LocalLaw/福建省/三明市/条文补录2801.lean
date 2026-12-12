import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《三明市万寿岩遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820be686263
原文节选
第二十条（节选）　报刊、广播、电视、网络等公共媒体应当加强遗址保护的宣传，
加强工作力度核对
-/
def check_c289e5bf08d1_20 : Rule := ⟨"报刊、广播、电视、网络等公共媒体", .strengthen, "加强", "遗址保护的宣传"⟩
theorem rule_c289e5bf08d1_20 (e : Evidence) :
    review check_c289e5bf08d1_20 e = .met ↔ fulfilled check_c289e5bf08d1_20 e :=
  met_iff check_c289e5bf08d1_20 e
example : tests check_c289e5bf08d1_20 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《三明市三元区环城山体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1857c6f403375
原文节选
第二十五条（节选）　山体修复治理工程竣工后，由修复治理责任主体组织有关单位竣工验收，自然资源等有关主管部门应当加强修复治理工程质量的监督管理。
加强工作力度核对
-/
def check_ff7e433215ed_25 : Rule := ⟨"山体修复治理工程竣工后，由修复治理责任主体组织有关单位竣工验收，自然资源等有关主管部门", .strengthen, "加强", "修复治理工程质量的监督管理"⟩
theorem rule_ff7e433215ed_25 (e : Evidence) :
    review check_ff7e433215ed_25 e = .met ↔ fulfilled check_ff7e433215ed_25 e :=
  met_iff check_ff7e433215ed_25 e
example : tests check_ff7e433215ed_25 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《三明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b833314c1bbd
原文节选
第二十五条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_098a6b3f1848_25 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_098a6b3f1848_25 (e : Evidence) :
    review check_098a6b3f1848_25 e = .met ↔ fulfilled check_098a6b3f1848_25 e :=
  met_iff check_098a6b3f1848_25 e
example : tests check_098a6b3f1848_25 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《三明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b833314c1bbd
原文节选
第三十九条（节选）　专门委员会、常务委员会有关工作机构开展调查研究工作，应当邀请有关的市人民代表大会代表参加。
邀请职责核对
-/
def check_098a6b3f1848_39 : Rule := ⟨"专门委员会、常务委员会有关工作机构开展调查研究工作，", .procedure, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_098a6b3f1848_39 (e : Evidence) :
    review check_098a6b3f1848_39 e = .met ↔ fulfilled check_098a6b3f1848_39 e :=
  met_iff check_098a6b3f1848_39 e
example : tests check_098a6b3f1848_39 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《三明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b833314c1bbd
原文节选
第五十六条（节选）　有关专门委员会、常务委员会有关工作机构应当加强对规章的主动审查。
加强工作力度核对
-/
def check_098a6b3f1848_56 : Rule := ⟨"有关专门委员会、常务委员会有关工作机构", .strengthen, "加强", "对规章的主动审查"⟩
theorem rule_098a6b3f1848_56 (e : Evidence) :
    review check_098a6b3f1848_56 e = .met ↔ fulfilled check_098a6b3f1848_56 e :=
  met_iff check_098a6b3f1848_56 e
example : tests check_098a6b3f1848_56 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《三明市农村消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbd7ab7f70a86
原文节选
第五条（节选）　市、县（市、区）人民政府及其有关部门以及乡（镇）人民政府、街道办事处应当加强对农村消防法律法规以及消防安全知识、逃生自救技能等的宣传教育，
加强工作力度核对
-/
def check_5ce5789478fa_5 : Rule := ⟨"市、县（市、区）人民政府及其有关部门以及乡（镇）人民政府、街道办事处", .strengthen, "加强", "对农村消防法律法规以及消防安全知识、逃生自救技能等的宣传教育"⟩
theorem rule_5ce5789478fa_5 (e : Evidence) :
    review check_5ce5789478fa_5 e = .met ↔ fulfilled check_5ce5789478fa_5 e :=
  met_iff check_5ce5789478fa_5 e
example : tests check_5ce5789478fa_5 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《三明市杂交水稻种子生产管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c67d89260467e
原文节选
第三条（节选）　市、县（市、区）人民政府应当加大对种子生产基地、社会化服务体系、政务服务平台等方面建设的财政支持和金融服务力度；
加强工作力度核对
-/
def check_a9d9939181bd_3 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "加大", "对种子生产基地、社会化服务体系、政务服务平台等方面建设的财政支持和金融服务力度"⟩
theorem rule_a9d9939181bd_3 (e : Evidence) :
    review check_a9d9939181bd_3 e = .met ↔ fulfilled check_a9d9939181bd_3 e :=
  met_iff check_a9d9939181bd_3 e
example : tests check_a9d9939181bd_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《三明市泰宁历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a068ef637a4e
原文节选
第十二条（节选）　因特殊情况确需更改的，在依法报经批准前，县民政主管部门应当征求县名城保护管理机构、文化旅游主管部门的意见。
征求职责核对
-/
def check_f75aaeb10db0_12 : Rule := ⟨"因特殊情况确需更改的，在依法报经批准前，县民政主管部门", .procedure, "征求", "县名城保护管理机构、文化旅游主管部门的意见"⟩
theorem rule_f75aaeb10db0_12 (e : Evidence) :
    review check_f75aaeb10db0_12 e = .met ↔ fulfilled check_f75aaeb10db0_12 e :=
  met_iff check_f75aaeb10db0_12 e
example : tests check_f75aaeb10db0_12 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
