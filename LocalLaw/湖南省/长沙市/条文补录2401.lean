import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《长沙市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad87bed31c67
原文节选
第二十八条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_d3f3ca786257_28 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_d3f3ca786257_28 (e : Evidence) :
    review check_d3f3ca786257_28 e = .missing ↔ gap check_d3f3ca786257_28 e :=
  gap_iff check_d3f3ca786257_28 e
example : tests check_d3f3ca786257_28 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《长沙市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad87bed31c67
原文节选
第五十一条（节选）　评估情况应当向常务委员会报告。
报告报送要求
-/
def check_d3f3ca786257_51 : Rule := ⟨"评估情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_d3f3ca786257_51 (e : Evidence) :
    review check_d3f3ca786257_51 e = .missing ↔ gap check_d3f3ca786257_51 e :=
  gap_iff check_d3f3ca786257_51 e
example : tests check_d3f3ca786257_51 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《长沙市人民代表大会常务委员会立法听证办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ebb183926
原文节选
第九条（节选）　常务委员会办公厅应当在听证会举行二十日前发布听证公告，
公示公开要求
-/
def check_159bd244cdb1_9 : Rule := ⟨"常务委员会办公厅", none, "在听证会举行二十日前发布听证", none, .publish, "公告", ""⟩
theorem rule_159bd244cdb1_9 (e : Evidence) :
    review check_159bd244cdb1_9 e = .missing ↔ gap check_159bd244cdb1_9 e :=
  gap_iff check_159bd244cdb1_9 e
example : tests check_159bd244cdb1_9 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《长沙市人民代表大会常务委员会立法听证办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ebb183926
原文节选
第二十八条（节选）　听证报告作为审议地方性法规案的重要参考资料，应当报告常务委员会会议，
报告报送要求
-/
def check_159bd244cdb1_28 : Rule := ⟨"听证报告作为审议地方性法规案的重要参考资料，", none, "", none, .report, "报告", "常务委员会会议"⟩
theorem rule_159bd244cdb1_28 (e : Evidence) :
    review check_159bd244cdb1_28 e = .missing ↔ gap check_159bd244cdb1_28 e :=
  gap_iff check_159bd244cdb1_28 e
example : tests check_159bd244cdb1_28 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《长沙市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447ec2b5f5c
原文节选
第二十一条（节选）　在城市建成区内使用的非道路移动机械应当按照国家、省要求进行编码登记。
登记备案要求
-/
def check_007f4facfc71_21 : Rule := ⟨"在城市建成区内使用的非道路移动机械", none, "按照国家、省要求进行编码", none, .register, "登记", ""⟩
theorem rule_007f4facfc71_21 (e : Evidence) :
    review check_007f4facfc71_21 e = .missing ↔ gap check_007f4facfc71_21 e :=
  gap_iff check_007f4facfc71_21 e
example : tests check_007f4facfc71_21 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《长沙市湘江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447eb8a5f55
原文节选
第十七条（节选）　市、区县（市）人民政府生态环境主管部门和其他负有环境保护监督管理职责的部门应当依法公布长沙市湘江流域水环境质量状况。
公示公开要求
-/
def check_4f541893adba_17 : Rule := ⟨"市、区县（市）人民政府生态环境主管部门和其他负有环境保护监督管理职责的部门", some "依法", "", none, .publish, "公布", "长沙市湘江流域水环境质量状况"⟩
theorem rule_4f541893adba_17 (e : Evidence) :
    review check_4f541893adba_17 e = .missing ↔ gap check_4f541893adba_17 e :=
  gap_iff check_4f541893adba_17 e
example : tests check_4f541893adba_17 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《长沙市湘江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447eb8a5f55
原文节选
第三十条（节选）　遇有紧急情况，需要在其他水域停泊的，应当向市交通运输主管部门报告。
报告报送要求
-/
def check_4f541893adba_30 : Rule := ⟨"遇有紧急情况，需要在其他水域停泊的，", none, "向市交通运输主管部门", none, .report, "报告", ""⟩
theorem rule_4f541893adba_30 (e : Evidence) :
    review check_4f541893adba_30 e = .missing ↔ gap check_4f541893adba_30 e :=
  gap_iff check_4f541893adba_30 e
example : tests check_4f541893adba_30 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《长沙市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f0c256d1d
原文节选
第二十三条（节选）　住宅小区和农村集中居住点的管理责任人，应当公布可回收物、有害垃圾投放容器设置地点和大件垃圾投放地点，
公示公开要求
-/
def check_9a13eacbc090_23 : Rule := ⟨"住宅小区和农村集中居住点的管理责任人，", none, "", none, .publish, "公布", "可回收物、有害垃圾投放容器设置地点和大件垃圾投放地点"⟩
theorem rule_9a13eacbc090_23 (e : Evidence) :
    review check_9a13eacbc090_23 e = .missing ↔ gap check_9a13eacbc090_23 e :=
  gap_iff check_9a13eacbc090_23 e
example : tests check_9a13eacbc090_23 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
