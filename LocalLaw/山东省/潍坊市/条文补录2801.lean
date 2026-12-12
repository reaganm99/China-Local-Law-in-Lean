import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《潍坊市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a5c0ba52738
原文节选
第十二条（节选）　服务对象应当配合承办单位办理热线事项，
配合职责核对
-/
def check_fd39b590c43e_12 : Rule := ⟨"服务对象", .assistance, "配合", "承办单位办理热线事项"⟩
theorem rule_fd39b590c43e_12 (e : Evidence) :
    review check_fd39b590c43e_12 e = .met ↔ fulfilled check_fd39b590c43e_12 e :=
  met_iff check_fd39b590c43e_12 e
example : tests check_fd39b590c43e_12 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《潍坊市会展业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bac5fa3562aed
原文节选
第十一条（节选）　市、县（市、区）人民政府应当加大对社会投资举办重大会展活动的扶持补助力度。
加强工作力度核对
-/
def check_f2fc287c1390_11 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "加大", "对社会投资举办重大会展活动的扶持补助力度"⟩
theorem rule_f2fc287c1390_11 (e : Evidence) :
    review check_f2fc287c1390_11 e = .met ↔ fulfilled check_f2fc287c1390_11 e :=
  met_iff check_f2fc287c1390_11 e
example : tests check_f2fc287c1390_11 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《潍坊市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787382eb17ed7
原文节选
第三十三条（节选）　常务委员会分组会议审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_644c50a64345_33 : Rule := ⟨"常务委员会分组会议审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_644c50a64345_33 (e : Evidence) :
    review check_644c50a64345_33 e = .met ↔ fulfilled check_644c50a64345_33 e :=
  met_iff check_644c50a64345_33 e
example : tests check_644c50a64345_33 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《潍坊市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192c2660d293c24
原文节选
第三十四条（节选）　市、县（市、区）人民政府应当支持第三方运营主体，
支持职责核对
-/
def check_25ca18dd5896_34 : Rule := ⟨"市、县（市、区）人民政府", .assistance, "支持", "第三方运营主体"⟩
theorem rule_25ca18dd5896_34 (e : Evidence) :
    review check_25ca18dd5896_34 e = .met ↔ fulfilled check_25ca18dd5896_34 e :=
  met_iff check_25ca18dd5896_34 e
example : tests check_25ca18dd5896_34 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《潍坊市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3573210a31c0
原文节选
第三十七条（节选）　市、县（市、区）人民政府应当支持养老服务组织连锁化、集团化、品牌化发展，
支持职责核对
-/
def check_00a3dc253861_37 : Rule := ⟨"市、县（市、区）人民政府", .assistance, "支持", "养老服务组织连锁化、集团化、品牌化发展"⟩
theorem rule_00a3dc253861_37 (e : Evidence) :
    review check_00a3dc253861_37 e = .met ↔ fulfilled check_00a3dc253861_37 e :=
  met_iff check_00a3dc253861_37 e
example : tests check_00a3dc253861_37 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《潍坊市快递条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a1243f8c7421
原文节选
第七条（节选）　业主委员会、城市居民委员会、村民委员会应当支持经营快递业务的企业在住宅区、村庄设置智能快递柜等公益性快递末端服务设施，
支持职责核对
-/
def check_3b5399f23622_7 : Rule := ⟨"业主委员会、城市居民委员会、村民委员会", .assistance, "支持", "经营快递业务的企业在住宅区、村庄设置智能快递柜等公益性快递末端服务设施"⟩
theorem rule_3b5399f23622_7 (e : Evidence) :
    review check_3b5399f23622_7 e = .met ↔ fulfilled check_3b5399f23622_7 e :=
  met_iff check_3b5399f23622_7 e
example : tests check_3b5399f23622_7 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《潍坊市快递条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a1243f8c7421
原文节选
第十三条（节选）　市、县（市、区）人民政府及其有关部门应当支持经营快递业务的企业加强对快递从业人员的教育培训，
支持职责核对
-/
def check_3b5399f23622_13 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .assistance, "支持", "经营快递业务的企业加强对快递从业人员的教育培训"⟩
theorem rule_3b5399f23622_13 (e : Evidence) :
    review check_3b5399f23622_13 e = .met ↔ fulfilled check_3b5399f23622_13 e :=
  met_iff check_3b5399f23622_13 e
example : tests check_3b5399f23622_13 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《潍坊市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023e076a87cf1
原文节选
第三十六条（节选）　学校和家庭应当加强青少年的文明行为习惯养成教育。
加强工作力度核对
-/
def check_13f2540452ed_36 : Rule := ⟨"学校和家庭", .strengthen, "加强", "青少年的文明行为习惯养成教育"⟩
theorem rule_13f2540452ed_36 (e : Evidence) :
    review check_13f2540452ed_36 e = .met ↔ fulfilled check_13f2540452ed_36 e :=
  met_iff check_13f2540452ed_36 e
example : tests check_13f2540452ed_36 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《潍坊市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023deea9b7cee
原文节选
第三十六条（节选）　市、沿海县级市人民政府应当引导现有网箱配备环保设施，
引导职责核对
-/
def check_52b38420a9d9_36 : Rule := ⟨"市、沿海县级市人民政府", .promotion, "引导", "现有网箱配备环保设施"⟩
theorem rule_52b38420a9d9_36 (e : Evidence) :
    review check_52b38420a9d9_36 e = .met ↔ fulfilled check_52b38420a9d9_36 e :=
  met_iff check_52b38420a9d9_36 e
example : tests check_52b38420a9d9_36 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《潍坊市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023dfc8f36839
原文节选
第四条（节选）　市、沿海县级人民政府应当加强对海洋牧场发展的组织领导和统筹协调，
加强工作力度核对
-/
def check_ffb29b320ede_4 : Rule := ⟨"市、沿海县级人民政府", .strengthen, "加强", "对海洋牧场发展的组织领导和统筹协调"⟩
theorem rule_ffb29b320ede_4 (e : Evidence) :
    review check_ffb29b320ede_4 e = .met ↔ fulfilled check_ffb29b320ede_4 e :=
  met_iff check_ffb29b320ede_4 e
example : tests check_ffb29b320ede_4 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《潍坊市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547d4b5053d1
原文节选
第三十五条（节选）　市、县（市、区）人民政府应当推动智慧消防建设，
推动职责核对
-/
def check_7e65bc0b89c6_35 : Rule := ⟨"市、县（市、区）人民政府", .promotion, "推动", "智慧消防建设"⟩
theorem rule_7e65bc0b89c6_35 (e : Evidence) :
    review check_7e65bc0b89c6_35 e = .met ↔ fulfilled check_7e65bc0b89c6_35 e :=
  met_iff check_7e65bc0b89c6_35 e
example : tests check_7e65bc0b89c6_35 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《潍坊市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24dadc0e1fc2
原文节选
第六十条（节选）　在物业服务区域内，物业服务人应当加强电动车停放管理，
加强工作力度核对
-/
def check_979647aa11db_60 : Rule := ⟨"在物业服务区域内，物业服务人", .strengthen, "加强", "电动车停放管理"⟩
theorem rule_979647aa11db_60 (e : Evidence) :
    review check_979647aa11db_60 e = .met ↔ fulfilled check_979647aa11db_60 e :=
  met_iff check_979647aa11db_60 e
example : tests check_979647aa11db_60 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《潍坊市红色文化资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a13eb50060bf6
原文节选
第二十五条（节选）　在实施旧城旧村改造和重大工程建设前，市、县（市、区）人民政府应当组织红色文化资源调查，
组织职责核对
-/
def check_0aed0c475d80_25 : Rule := ⟨"在实施旧城旧村改造和重大工程建设前，市、县（市、区）人民政府", .coordination, "组织", "红色文化资源调查"⟩
theorem rule_0aed0c475d80_25 (e : Evidence) :
    review check_0aed0c475d80_25 e = .met ↔ fulfilled check_0aed0c475d80_25 e :=
  met_iff check_0aed0c475d80_25 e
example : tests check_0aed0c475d80_25 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《潍坊市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a124e87d5f5d
原文节选
第六条（节选）　新闻、出版、广播、电视、互联网等有关单位，应当加强道路交通安全法律、法规宣传，
加强工作力度核对
-/
def check_3b38080ff161_6 : Rule := ⟨"新闻、出版、广播、电视、互联网等有关单位，", .strengthen, "加强", "道路交通安全法律、法规宣传"⟩
theorem rule_3b38080ff161_6 (e : Evidence) :
    review check_3b38080ff161_6 e = .met ↔ fulfilled check_3b38080ff161_6 e :=
  met_iff check_3b38080ff161_6 e
example : tests check_3b38080ff161_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《潍坊市青州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707622e0630140
原文节选
第二十三条（节选）　青州古城内应当加强雨污分流和海绵城市的规划、建设。
加强工作力度核对
-/
def check_b4d17d614b45_23 : Rule := ⟨"青州古城内", .strengthen, "加强", "雨污分流和海绵城市的规划、建设"⟩
theorem rule_b4d17d614b45_23 (e : Evidence) :
    review check_b4d17d614b45_23 e = .met ↔ fulfilled check_b4d17d614b45_23 e :=
  met_iff check_b4d17d614b45_23 e
example : tests check_b4d17d614b45_23 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
