import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《荆州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047593cdc754c
原文节选
第八条（节选）　扬尘污染防治责任主体应当建立扬尘污染防治管理制度，
建立或设立事项
-/
def check_7c25b2964ba1_8 : Rule := ⟨.establish, "扬尘污染防治责任主体", "扬尘污染防治管理制度"⟩
theorem rule_7c25b2964ba1_8 (e : Evidence) :
    review check_7c25b2964ba1_8 e = .missing ↔ gap check_7c25b2964ba1_8 e :=
  gap_iff check_7c25b2964ba1_8 e
example : tests check_7c25b2964ba1_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《荆州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04758fe2f7540
原文节选
第二十六条（节选）　住房和城乡建设、交通运输、卫生计生、环境保护、文物旅游、林业、水利等部门应当将文明行为促进工作纳入管理职责范围，
纳入或列入事项
-/
def check_de46115e1705_26 : Rule := ⟨.includeIn "管理职责范围", "住房和城乡建设、交通运输、卫生计生、环境保护、文物旅游、林业、水利等部门", "文明行为促进工作"⟩
theorem rule_de46115e1705_26 (e : Evidence) :
    review check_de46115e1705_26 e = .missing ↔ gap check_de46115e1705_26 e :=
  gap_iff check_de46115e1705_26 e
example : tests check_de46115e1705_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《荆州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04758fe2f7540
原文节选
第二十七条（节选）　行政服务、出租车等窗口服务行业应当制定实施文明行为标准和规范，
制定文件
-/
def check_de46115e1705_27 : Rule := ⟨.formulate, "行政服务、出租车等窗口服务行业", "实施文明行为标准和规范"⟩
theorem rule_de46115e1705_27 (e : Evidence) :
    review check_de46115e1705_27 e = .missing ↔ gap check_de46115e1705_27 e :=
  gap_iff check_de46115e1705_27 e
example : tests check_de46115e1705_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《荆州市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04758c2610350
原文节选
第六条（节选）　市、区人民政府应当将水环境质量状况、饮用水水源地保护、水功能区水质、地表水考核断面水质、重点水污染物总量控制、生态流量等纳入目标考核内容。
纳入或列入事项
-/
def check_eec162da5149_6 : Rule := ⟨.includeIn "目标考核内容", "市、区人民政府", "水环境质量状况、饮用水水源地保护、水功能区水质、地表水考核断面水质、重点水污染物总量控制、生态流量等"⟩
theorem rule_eec162da5149_6 (e : Evidence) :
    review check_eec162da5149_6 e = .missing ↔ gap check_eec162da5149_6 e :=
  gap_iff check_eec162da5149_6 e
example : tests check_eec162da5149_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《荆州市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04758c2610350
原文节选
第二十一条（节选）　市、区人民政府生态环境主管部门应当健全沮漳河流域水环境质量监测网络，
健全或完善事项
-/
def check_eec162da5149_21 : Rule := ⟨.improve, "市、区人民政府生态环境主管部门", "沮漳河流域水环境质量监测网络"⟩
theorem rule_eec162da5149_21 (e : Evidence) :
    review check_eec162da5149_21 e = .missing ↔ gap check_eec162da5149_21 e :=
  gap_iff check_eec162da5149_21 e
example : tests check_eec162da5149_21 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《荆州市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04758c2610350
原文节选
第二十九条（节选）　尾矿库运营、管理单位应当建立健全尾矿库污染隐患排查治理制度，
建立与健全事项
-/
def check_eec162da5149_29 : Rule := ⟨.both, "尾矿库运营、管理单位", "尾矿库污染隐患排查治理制度"⟩
theorem rule_eec162da5149_29 (e : Evidence) :
    review check_eec162da5149_29 e = .missing ↔ gap check_eec162da5149_29 e :=
  gap_iff check_eec162da5149_29 e
example : tests check_eec162da5149_29 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《荆州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a6235f72216
原文节选
第九条（节选）　教育行政部门、学校应当将电动自行车交通安全和消防安全教育纳入法治宣传教育内容。
纳入或列入事项
-/
def check_158a42322335_9 : Rule := ⟨.includeIn "法治宣传教育内容", "教育行政部门、学校", "电动自行车交通安全和消防安全教育"⟩
theorem rule_158a42322335_9 (e : Evidence) :
    review check_158a42322335_9 e = .missing ↔ gap check_158a42322335_9 e :=
  gap_iff check_158a42322335_9 e
example : tests check_158a42322335_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
