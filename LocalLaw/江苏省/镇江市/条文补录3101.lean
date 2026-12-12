import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《镇江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f334eba6104f
原文节选
第六十四条（节选）　住宅专项维修资金的增值收益，扣除业主房屋分户账滚存资金（利息）和必要管理费用的剩余部分，可以建立维修资金统筹分账，
可选组织及规划
-/
def check_d7f796a17a9e_64 : Rule := ⟨"住宅专项维修资金的增值收益，扣除业主房屋分户账滚存资金（利息）和必要管理费用的剩余部分，", none, none, .organization, "建立", "维修资金统筹分账"⟩
theorem rule_d7f796a17a9e_64 (e : Evidence) (c : Claim) :
    review check_d7f796a17a9e_64 e c = .supported ↔ supported check_d7f796a17a9e_64 e c :=
  supported_iff check_d7f796a17a9e_64 e c
example : tests check_d7f796a17a9e_64 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《镇江市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a25384b010854
原文节选
第十三条（节选）　列入市、县级市（区）人民政府农贸市场建设、升级改造计划的项目，经有关部门验收合格并实际经营后，可以按照规定申请政府专项补助资金。
可选申请及提议
-/
def check_2b7ce37ec522_13 : Rule := ⟨"列入市、县级市（区）人民政府农贸市场建设、升级改造计划的项目，经有关部门验收合格并实际经营后，", none, some "按照规定", .request, "申请", "政府专项补助资金"⟩
theorem rule_2b7ce37ec522_13 (e : Evidence) (c : Claim) :
    review check_2b7ce37ec522_13 e c = .supported ↔ supported check_2b7ce37ec522_13 e c :=
  supported_iff check_2b7ce37ec522_13 e c
example : tests check_2b7ce37ec522_13 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《镇江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61ed54f35ab8
原文节选
第二十六条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_a006f5967c82_26 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_a006f5967c82_26 (e : Evidence) (c : Claim) :
    review check_a006f5967c82_26 e c = .supported ↔ supported check_a006f5967c82_26 e c :=
  supported_iff check_a006f5967c82_26 e c
example : tests check_a006f5967c82_26 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《镇江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61ed54f35ab8
原文节选
第三十三条（节选）　常务委员会审议地方性法规案时，根据需要，可以召开全体会议，
可选议事与提交程序
-/
def check_a006f5967c82_33 : Rule := ⟨"常务委员会审议地方性法规案时，根据需要，", some "根据需要", none, .convene, "召开", "全体会议"⟩
theorem rule_a006f5967c82_33 (e : Evidence) (c : Claim) :
    review check_a006f5967c82_33 e c = .supported ↔ supported check_a006f5967c82_33 e c :=
  supported_iff check_a006f5967c82_33 e c
example : tests check_a006f5967c82_33 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《镇江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61ed54f35ab8
原文节选
第四十七条（节选）　法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
可选决策程序
-/
def check_a006f5967c82_47 : Rule := ⟨"法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，", none, none, .decision, "决定", "将个别意见分歧较大的重要条款提请常务委员会会议单独表决"⟩
theorem rule_a006f5967c82_47 (e : Evidence) (c : Claim) :
    review check_a006f5967c82_47 e c = .supported ↔ supported check_a006f5967c82_47 e c :=
  supported_iff check_a006f5967c82_47 e c
example : tests check_a006f5967c82_47 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《镇江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61ed54f35ab8
原文节选
第四十八条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_a006f5967c82_48 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_a006f5967c82_48 (e : Evidence) (c : Claim) :
    review check_a006f5967c82_48 e c = .supported ↔ supported check_a006f5967c82_48 e c :=
  supported_iff check_a006f5967c82_48 e c
example : tests check_a006f5967c82_48 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《镇江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61ed54f35ab8
原文节选
第四十九条（节选）　列入常务委员会会议审议的地方性法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满一年的，或者因暂不付表决经过一年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_a006f5967c82_49 : Rule := ⟨"列入常务委员会会议审议的地方性法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满一年的，或者因暂不付表决经过一年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_a006f5967c82_49 (e : Evidence) (c : Claim) :
    review check_a006f5967c82_49 e c = .supported ↔ supported check_a006f5967c82_49 e c :=
  supported_iff check_a006f5967c82_49 e c
example : tests check_a006f5967c82_49 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《镇江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61ed54f35ab8
原文节选
第五十七条（节选）　编制立法规划、立法计划，起草、修改法律关系复杂或者存在重大意见分歧的法规草案，可以开展立法协商，
可选组织及规划
-/
def check_a006f5967c82_57 : Rule := ⟨"编制立法规划、立法计划，起草、修改法律关系复杂或者存在重大意见分歧的法规草案，", none, none, .organization, "开展", "立法协商"⟩
theorem rule_a006f5967c82_57 (e : Evidence) (c : Claim) :
    review check_a006f5967c82_57 e c = .supported ↔ supported check_a006f5967c82_57 e c :=
  supported_iff check_a006f5967c82_57 e c
example : tests check_a006f5967c82_57 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《镇江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61ed54f35ab8
原文节选
第六十二条（节选）　市人民代表大会及其常务委员会可以根据改革发展的需要，决定就特定事项授权在规定期限和范围内暂时调整或者暂时停止适用地方性法规的部分规定。
可选决策程序
-/
def check_a006f5967c82_62 : Rule := ⟨"市人民代表大会及其常务委员会", none, some "根据改革发展的需要", .decision, "决定", "就特定事项授权在规定期限和范围内暂时调整或者暂时停止适用地方性法规的部分规定"⟩
theorem rule_a006f5967c82_62 (e : Evidence) (c : Claim) :
    review check_a006f5967c82_62 e c = .supported ↔ supported check_a006f5967c82_62 e c :=
  supported_iff check_a006f5967c82_62 e c
example : tests check_a006f5967c82_62 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《镇江市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc10d8e50076f
原文节选
第三十八条（节选）　市、县级市（区）人民政府以及历史文化名村、传统村落所在地的村集体经济组织在坚持保护优先的原则下，可以成立相关市场主体，
可选组织及规划
-/
def check_cb9e1d1b3a21_38 : Rule := ⟨"市、县级市（区）人民政府以及历史文化名村、传统村落所在地的村集体经济组织在坚持保护优先的原则下，", none, none, .organization, "成立", "相关市场主体"⟩
theorem rule_cb9e1d1b3a21_38 (e : Evidence) (c : Claim) :
    review check_cb9e1d1b3a21_38 e c = .supported ↔ supported check_cb9e1d1b3a21_38 e c :=
  supported_iff check_cb9e1d1b3a21_38 e c
example : tests check_cb9e1d1b3a21_38 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《镇江市城乡网格化社会治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a57021fd83182
原文节选
第十八条（节选）　鼓励村（居）民委员会在网格内建立健全议事协商制度，可以建立由村（居）民委员会、业主委员会（物业管理委员会）、村（居）民代表、基层群团组织、物业服务企业等组成的议事协商委员会，
可选组织及规划
-/
def check_93acef6c4369_18 : Rule := ⟨"鼓励村（居）民委员会在网格内建立健全议事协商制度，", none, none, .organization, "建立", "由村（居）民委员会、业主委员会（物业管理委员会）、村（居）民代表、基层群团组织、物业服务企业等组成的议事协商委员会"⟩
theorem rule_93acef6c4369_18 (e : Evidence) (c : Claim) :
    review check_93acef6c4369_18 e c = .supported ↔ supported check_93acef6c4369_18 e c :=
  supported_iff check_93acef6c4369_18 e c
example : tests check_93acef6c4369_18 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《镇江市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588731209528c
原文节选
第十七条（节选）　已建立电梯专项维修资金的，业主对住宅电梯进行更新改造时，可以依法申请使用电梯专项维修资金。
可选申请及提议
-/
def check_e68a25aa4d11_17 : Rule := ⟨"已建立电梯专项维修资金的，业主对住宅电梯进行更新改造时，", none, some "依法", .request, "申请", "使用电梯专项维修资金"⟩
theorem rule_e68a25aa4d11_17 (e : Evidence) (c : Claim) :
    review check_e68a25aa4d11_17 e c = .supported ↔ supported check_e68a25aa4d11_17 e c :=
  supported_iff check_e68a25aa4d11_17 e c
example : tests check_e68a25aa4d11_17 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《镇江市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588731209528c
原文节选
第三十四条（节选）　特种设备安全监督管理部门可以委托电梯检验、检测机构对电梯事故隐患进行鉴定，
可选委托、授权及邀请
-/
def check_e68a25aa4d11_34 : Rule := ⟨"特种设备安全监督管理部门", none, none, .entrust, "委托", "电梯检验、检测机构对电梯事故隐患进行鉴定"⟩
theorem rule_e68a25aa4d11_34 (e : Evidence) (c : Claim) :
    review check_e68a25aa4d11_34 e c = .supported ↔ supported check_e68a25aa4d11_34 e c :=
  supported_iff check_e68a25aa4d11_34 e c
example : tests check_e68a25aa4d11_34 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《镇江香醋保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3ca3904ad
原文节选
第十四条（节选）　符合镇江香醋国家标准的生产者，可以同时申请使用镇江香醋集体商标、地理标志产品专用标志，
可选申请及提议
-/
def check_f257aa95d353_14 : Rule := ⟨"符合镇江香醋国家标准的生产者，", none, some "同时", .request, "申请", "使用镇江香醋集体商标、地理标志产品专用标志"⟩
theorem rule_f257aa95d353_14 (e : Evidence) (c : Claim) :
    review check_f257aa95d353_14 e c = .supported ↔ supported check_f257aa95d353_14 e c :=
  supported_iff check_f257aa95d353_14 e c
example : tests check_f257aa95d353_14 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
