import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《张家界市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a767f4e22589
原文节选
第十条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_97552dd6ac9a_10 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_97552dd6ac9a_10 (e : Evidence) :
    review check_97552dd6ac9a_10 e = .met ↔ fulfilled check_97552dd6ac9a_10 e :=
  met_iff check_97552dd6ac9a_10 e
example : tests check_97552dd6ac9a_10 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《张家界市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a767f4e22589
原文节选
第二十条（节选）　常务委员会会议审议地方性法规案，应当邀请有关的人大代表列席会议。
邀请职责核对
-/
def check_97552dd6ac9a_20 : Rule := ⟨"常务委员会会议审议地方性法规案，", .procedure, "邀请", "有关的人大代表列席会议"⟩
theorem rule_97552dd6ac9a_20 (e : Evidence) :
    review check_97552dd6ac9a_20 e = .met ↔ fulfilled check_97552dd6ac9a_20 e :=
  met_iff check_97552dd6ac9a_20 e
example : tests check_97552dd6ac9a_20 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《张家界市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a767f4e22589
原文节选
第二十三条（节选）　市人民代表大会常务委员会审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_97552dd6ac9a_23 : Rule := ⟨"市人民代表大会常务委员会审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_97552dd6ac9a_23 (e : Evidence) :
    review check_97552dd6ac9a_23 e = .met ↔ fulfilled check_97552dd6ac9a_23 e :=
  met_iff check_97552dd6ac9a_23 e
example : tests check_97552dd6ac9a_23 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《张家界市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016855fef9b30e1b
原文节选
第三条（节选）　促进全域旅游发展，应当推进旅游与新型工业化、信息化、城镇化、农业现代化以及乡村振兴相结合，
推进职责核对
-/
def check_3511dabcf897_3 : Rule := ⟨"促进全域旅游发展，", .promotion, "推进", "旅游与新型工业化、信息化、城镇化、农业现代化以及乡村振兴相结合"⟩
theorem rule_3511dabcf897_3 (e : Evidence) :
    review check_3511dabcf897_3 e = .met ↔ fulfilled check_3511dabcf897_3 e :=
  met_iff check_3511dabcf897_3 e
example : tests check_3511dabcf897_3 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《张家界市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016855fef9b30e1b
原文节选
第九条（节选）　市、区县人民政府及其旅游主管部门应当统筹推广以张家界为核心品牌的旅游形象。
统筹职责核对
-/
def check_3511dabcf897_9 : Rule := ⟨"市、区县人民政府及其旅游主管部门", .coordination, "统筹", "推广以张家界为核心品牌的旅游形象"⟩
theorem rule_3511dabcf897_9 (e : Evidence) :
    review check_3511dabcf897_9 e = .met ↔ fulfilled check_3511dabcf897_9 e :=
  met_iff check_3511dabcf897_9 e
example : tests check_3511dabcf897_9 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《张家界市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016855fef9b30e1b
原文节选
第十六条（节选）　市、区县人民政府应当推进工业、农业、林业、商业、文化、体育、科技等资源开发，
推进职责核对
-/
def check_3511dabcf897_16 : Rule := ⟨"市、区县人民政府", .promotion, "推进", "工业、农业、林业、商业、文化、体育、科技等资源开发"⟩
theorem rule_3511dabcf897_16 (e : Evidence) :
    review check_3511dabcf897_16 e = .met ↔ fulfilled check_3511dabcf897_16 e :=
  met_iff check_3511dabcf897_16 e
example : tests check_3511dabcf897_16 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《张家界市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016855fef9b30e1b
原文节选
第十七条（节选）　市、区县人民政府应当引导建立多元化的旅游产业体系，
引导职责核对
-/
def check_3511dabcf897_17 : Rule := ⟨"市、区县人民政府", .promotion, "引导", "建立多元化的旅游产业体系"⟩
theorem rule_3511dabcf897_17 (e : Evidence) :
    review check_3511dabcf897_17 e = .met ↔ fulfilled check_3511dabcf897_17 e :=
  met_iff check_3511dabcf897_17 e
example : tests check_3511dabcf897_17 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《张家界市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016855fef9b30e1b
原文节选
第三十一条（节选）　乡村旅游开发应当征求当地居民意见，
征求职责核对
-/
def check_3511dabcf897_31 : Rule := ⟨"乡村旅游开发", .procedure, "征求", "当地居民意见"⟩
theorem rule_3511dabcf897_31 (e : Evidence) :
    review check_3511dabcf897_31 e = .met ↔ fulfilled check_3511dabcf897_31 e :=
  met_iff check_3511dabcf897_31 e
example : tests check_3511dabcf897_31 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《张家界市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016855fef9b30e1b
原文节选
第三十四条（节选）　市、区县人民政府应当鼓励旅游经营者开发自驾游产品，
鼓励职责核对
-/
def check_3511dabcf897_34 : Rule := ⟨"市、区县人民政府", .promotion, "鼓励", "旅游经营者开发自驾游产品"⟩
theorem rule_3511dabcf897_34 (e : Evidence) :
    review check_3511dabcf897_34 e = .met ↔ fulfilled check_3511dabcf897_34 e :=
  met_iff check_3511dabcf897_34 e
example : tests check_3511dabcf897_34 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《张家界市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016855fef9b30e1b
原文节选
第三十九条（节选）　市、区县人民政府应当推进旅游信息化建设，
推进职责核对
-/
def check_3511dabcf897_39 : Rule := ⟨"市、区县人民政府", .promotion, "推进", "旅游信息化建设"⟩
theorem rule_3511dabcf897_39 (e : Evidence) :
    review check_3511dabcf897_39 e = .met ↔ fulfilled check_3511dabcf897_39 e :=
  met_iff check_3511dabcf897_39 e
example : tests check_3511dabcf897_39 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《张家界市城乡建筑风貌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed85a3cf79ed
原文节选
第五条（节选）　市、县（区）人民政府应当加强城乡建筑风貌管理工作的组织领导和统筹协调。
加强工作力度核对
-/
def check_bad13381ab3a_5 : Rule := ⟨"市、县（区）人民政府", .strengthen, "加强", "城乡建筑风貌管理工作的组织领导和统筹协调"⟩
theorem rule_bad13381ab3a_5 (e : Evidence) :
    review check_bad13381ab3a_5 e = .met ↔ fulfilled check_bad13381ab3a_5 e :=
  met_iff check_bad13381ab3a_5 e
example : tests check_bad13381ab3a_5 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《张家界市景区无障碍环境建设规定》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a6d5c33a117da
原文节选
第六条（节选）　市、县（区）人民政府及相关部门在编制景区建设规划时，应当征求残疾人、老年人代表以及残疾人联合会、老龄协会等的意见，
征求职责核对
-/
def check_50eba88030dc_6 : Rule := ⟨"市、县（区）人民政府及相关部门在编制景区建设规划时，", .procedure, "征求", "残疾人、老年人代表以及残疾人联合会、老龄协会等的意见"⟩
theorem rule_50eba88030dc_6 (e : Evidence) :
    review check_50eba88030dc_6 e = .met ↔ fulfilled check_50eba88030dc_6 e :=
  met_iff check_50eba88030dc_6 e
example : tests check_50eba88030dc_6 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《张家界市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef7e0a8662d50
原文节选
第十七条（节选）　爱卫会应当组织开展多种形式的禁烟、控烟宣传教育工作，
组织开展职责核对
-/
def check_ee65727510aa_17 : Rule := ⟨"爱卫会", .combined, "组织开展", "多种形式的禁烟、控烟宣传教育工作"⟩
theorem rule_ee65727510aa_17 (e : Evidence) :
    review check_ee65727510aa_17 e = .met ↔ fulfilled check_ee65727510aa_17 e :=
  met_iff check_ee65727510aa_17 e
example : tests check_ee65727510aa_17 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《张家界市野外用火管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019449147f516f77
原文节选
第六条（节选）　乡（镇）人民政府、街道办事处对报备的用火行为应当加强现场指导和监督检查。
加强工作力度核对
-/
def check_5ce60a540aba_6 : Rule := ⟨"乡（镇）人民政府、街道办事处对报备的用火行为", .strengthen, "加强", "现场指导和监督检查"⟩
theorem rule_5ce60a540aba_6 (e : Evidence) :
    review check_5ce60a540aba_6 e = .met ↔ fulfilled check_5ce60a540aba_6 e :=
  met_iff check_5ce60a540aba_6 e
example : tests check_5ce60a540aba_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
