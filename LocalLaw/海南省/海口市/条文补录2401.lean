import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《海口市人民代表大会常务委员会讨论决定重大事项办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a085acb7823d9d
原文节选
第三条（节选）　市人大常委会行使讨论、决定重大事项职权的情况，应当向市人民代表大会报告。
报告报送要求
-/
def check_c70c2068c099_3 : Rule := ⟨"市人大常委会行使讨论、决定重大事项职权的情况，", none, "向市人民代表大会", none, .report, "报告", ""⟩
theorem rule_c70c2068c099_3 (e : Evidence) :
    review check_c70c2068c099_3 e = .missing ↔ gap check_c70c2068c099_3 e :=
  gap_iff check_c70c2068c099_3 e
example : tests check_c70c2068c099_3 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《海口市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eeee414760f85
原文节选
第十六条（节选）　会议讨论情况和意见应当向主席团报告；
报告报送要求
-/
def check_7088bbed4a44_16 : Rule := ⟨"会议讨论情况和意见", none, "向主席团", none, .report, "报告", ""⟩
theorem rule_7088bbed4a44_16 (e : Evidence) :
    review check_7088bbed4a44_16 e = .missing ↔ gap check_7088bbed4a44_16 e :=
  gap_iff check_7088bbed4a44_16 e
example : tests check_7088bbed4a44_16 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《海口市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f96962dba
原文节选
第三十九条（节选）　市交通部门和公交客运管理机构应当将投诉举报电话向社会公布。
公示公开要求
-/
def check_eb2336caf7cb_39 : Rule := ⟨"市交通部门和公交客运管理机构", none, "将投诉举报电话", some "向社会", .publish, "公布", ""⟩
theorem rule_eb2336caf7cb_39 (e : Evidence) :
    review check_eb2336caf7cb_39 e = .missing ↔ gap check_eb2336caf7cb_39 e :=
  gap_iff check_eb2336caf7cb_39 e
example : tests check_eb2336caf7cb_39 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《海口市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282722bc69d4
原文节选
第四十三条（节选）　论证情况应当向市人大常委会报告。
报告报送要求
-/
def check_8857ef91bd5b_43 : Rule := ⟨"论证情况", none, "向市人大常委会", none, .report, "报告", ""⟩
theorem rule_8857ef91bd5b_43 (e : Evidence) :
    review check_8857ef91bd5b_43 e = .missing ↔ gap check_8857ef91bd5b_43 e :=
  gap_iff check_8857ef91bd5b_43 e
example : tests check_8857ef91bd5b_43 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《海口市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282722bc69d4
原文节选
第四十七条（节选）　公布地方性法规的公告应当载明该地方性法规的制定机关、批准机关和通过、批准、施行的日期。
登记备案要求
-/
def check_8857ef91bd5b_47 : Rule := ⟨"公布地方性法规的公告", none, "", none, .register, "载明", "该地方性法规的制定机关、批准机关和通过、批准、施行的日期"⟩
theorem rule_8857ef91bd5b_47 (e : Evidence) :
    review check_8857ef91bd5b_47 e = .missing ↔ gap check_8857ef91bd5b_47 e :=
  gap_iff check_8857ef91bd5b_47 e
example : tests check_8857ef91bd5b_47 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《海口市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f
原文节选
第十四条（节选）　市人民政府应当将研究处理的情况及时向市人民代表大会常务委员会反馈。
通知告知要求
-/
def check_bfbbf9ab7d58_14 : Rule := ⟨"市人民政府", none, "将研究处理的情况及时向市人民代表大会常务委员会", none, .notify, "反馈", ""⟩
theorem rule_bfbbf9ab7d58_14 (e : Evidence) :
    review check_bfbbf9ab7d58_14 e = .missing ↔ gap check_bfbbf9ab7d58_14 e :=
  gap_iff check_bfbbf9ab7d58_14 e
example : tests check_bfbbf9ab7d58_14 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《海口市房地产中介服务管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b26a28b4e15b7
原文节选
第十二条（节选）　分支机构还应当公示设立该分支机构的房地产中介服务机构的经营地址及联系方式。
公示公开要求
-/
def check_30a32e3b248e_12 : Rule := ⟨"分支机构还", none, "", none, .publish, "公示", "设立该分支机构的房地产中介服务机构的经营地址及联系方式"⟩
theorem rule_30a32e3b248e_12 (e : Evidence) :
    review check_30a32e3b248e_12 e = .missing ↔ gap check_30a32e3b248e_12 e :=
  gap_iff check_30a32e3b248e_12 e
example : tests check_30a32e3b248e_12 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《海口市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018489fe6ebb76eb
原文节选
第十八条（节选）　转租房屋的，转租人应当提交出租人同意转租的证明；
报告报送要求
-/
def check_817aa7a2d896_18 : Rule := ⟨"转租房屋的，转租人", none, "", none, .report, "提交", "出租人同意转租的证明"⟩
theorem rule_817aa7a2d896_18 (e : Evidence) :
    review check_817aa7a2d896_18 e = .missing ↔ gap check_817aa7a2d896_18 e :=
  gap_iff check_817aa7a2d896_18 e
example : tests check_817aa7a2d896_18 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《海口市民办教育促进和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f706860e5
原文节选
第十六条（节选）　发布前应当向审批机关备案。
登记备案要求
-/
def check_039f9bb9df6c_16 : Rule := ⟨"发布前", none, "向审批机关", none, .register, "备案", ""⟩
theorem rule_039f9bb9df6c_16 (e : Evidence) :
    review check_039f9bb9df6c_16 e = .missing ↔ gap check_039f9bb9df6c_16 e :=
  gap_iff check_039f9bb9df6c_16 e
example : tests check_039f9bb9df6c_16 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《海口市江东新区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b8081c6676a65
原文节选
第二十一条（节选）　生态环境行政主管部门及其他相关部门、江东新区管理机构应当依法公开环境质量、环境监测、环境行政许可、行政处罚以及突发环境事件等信息。
公示公开要求
-/
def check_12485d76007f_21 : Rule := ⟨"生态环境行政主管部门及其他相关部门、江东新区管理机构", some "依法", "", none, .publish, "公开", "环境质量、环境监测、环境行政许可、行政处罚以及突发环境事件等信息"⟩
theorem rule_12485d76007f_21 (e : Evidence) :
    review check_12485d76007f_21 e = .missing ↔ gap check_12485d76007f_21 e :=
  gap_iff check_12485d76007f_21 e
example : tests check_12485d76007f_21 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《海口市法律援助若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4e22b49310e
原文节选
第六条（节选）　经济状况说明应当载明申请人的家庭人口状况、就业状况、家庭财产、家庭人均收入等信息。
登记备案要求
-/
def check_bae2b395882f_6 : Rule := ⟨"经济状况说明", none, "", none, .register, "载明", "申请人的家庭人口状况、就业状况、家庭财产、家庭人均收入等信息"⟩
theorem rule_bae2b395882f_6 (e : Evidence) :
    review check_bae2b395882f_6 e = .missing ↔ gap check_bae2b395882f_6 e :=
  gap_iff check_bae2b395882f_6 e
example : tests check_bae2b395882f_6 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《海口市湾长制规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dece86b434c0f
原文节选
第十条（节选）　本市各级湾长名单应当向社会公布。
公示公开要求
-/
def check_cf4085c03796_10 : Rule := ⟨"本市各级湾长名单", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_cf4085c03796_10 (e : Evidence) :
    review check_cf4085c03796_10 e = .missing ↔ gap check_cf4085c03796_10 e :=
  gap_iff check_cf4085c03796_10 e
example : tests check_cf4085c03796_10 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
