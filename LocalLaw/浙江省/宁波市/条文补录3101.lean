import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《宁波国家高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e82530169c23dc8d86bc8
原文节选
第十二条（节选）　高新区内的各类市场主体可以实行股份期权、利润分享、年薪制和技术、管理以及其他智力要素参与收益分配的制度。
可选办理方式
-/
def check_97021d2cfcef_12 : Rule := ⟨"高新区内的各类市场主体", none, none, .method, "实行", "股份期权、利润分享、年薪制和技术、管理以及其他智力要素参与收益分配的制度"⟩
theorem rule_97021d2cfcef_12 (e : Evidence) (c : Claim) :
    review check_97021d2cfcef_12 e c = .supported ↔ supported check_97021d2cfcef_12 e c :=
  supported_iff check_97021d2cfcef_12 e c
example : tests check_97021d2cfcef_12 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《宁波国家高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e82530169c23dc8d86bc8
原文节选
第十三条（节选）　高新区内经认定的高新技术企业，可以享受国家、省、市和高新区扶持高新技术产业的相关优惠政策。
可选办理方式
-/
def check_97021d2cfcef_13 : Rule := ⟨"高新区内经认定的高新技术企业，", none, none, .method, "享受", "国家、省、市和高新区扶持高新技术产业的相关优惠政策"⟩
theorem rule_97021d2cfcef_13 (e : Evidence) (c : Claim) :
    review check_97021d2cfcef_13 e c = .supported ↔ supported check_97021d2cfcef_13 e c :=
  supported_iff check_97021d2cfcef_13 e c
example : tests check_97021d2cfcef_13 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《宁波市专利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e8d192cc5
原文节选
第二十三条（节选）　管理专利工作的部门处理专利纠纷时，根据工作需要或者当事人请求，可以委托有关单位进行技术鉴定。
可选委托、授权及邀请
-/
def check_459260f1d5f9_23 : Rule := ⟨"管理专利工作的部门处理专利纠纷时，根据工作需要或者当事人请求，", none, none, .entrust, "委托", "有关单位进行技术鉴定"⟩
theorem rule_459260f1d5f9_23 (e : Evidence) (c : Claim) :
    review check_459260f1d5f9_23 e c = .supported ↔ supported check_459260f1d5f9_23 e c :=
  supported_iff check_459260f1d5f9_23 e c
example : tests check_459260f1d5f9_23 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《宁波市中等职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bf8e32a6c
原文节选
第九条（节选）　鼓励大型企业、社会组织和公民个人依法举办中等职业学校，其他企业事业组织可以参加联合办学。
可选议事与提交程序
-/
def check_a89cd1c9031c_9 : Rule := ⟨"鼓励大型企业、社会组织和公民个人依法举办中等职业学校，其他企业事业组织", none, none, .convene, "参加", "联合办学"⟩
theorem rule_a89cd1c9031c_9 (e : Evidence) (c : Claim) :
    review check_a89cd1c9031c_9 e c = .supported ↔ supported check_a89cd1c9031c_9 e c :=
  supported_iff check_a89cd1c9031c_9 e c
example : tests check_a89cd1c9031c_9 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《宁波市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f093e4f68
原文节选
第十条（节选）　在民间纠纷相对集中的行业领域，有关行业协会或者其他社会团体可以依法设立行业性、专业性人民调解委员会。
可选组织及规划
-/
def check_059b6c9e0ed7_10 : Rule := ⟨"在民间纠纷相对集中的行业领域，有关行业协会或者其他社会团体", none, some "依法", .organization, "设立", "行业性、专业性人民调解委员会"⟩
theorem rule_059b6c9e0ed7_10 (e : Evidence) (c : Claim) :
    review check_059b6c9e0ed7_10 e c = .supported ↔ supported check_059b6c9e0ed7_10 e c :=
  supported_iff check_059b6c9e0ed7_10 e c
example : tests check_059b6c9e0ed7_10 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《宁波市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f093e4f68
原文节选
第二十二条（节选）　人民调解委员会调解民间纠纷，在征得当事人同意后，可以邀请有关单位代表或者个人参加。
可选委托、授权及邀请
-/
def check_059b6c9e0ed7_22 : Rule := ⟨"人民调解委员会调解民间纠纷，在征得当事人同意后，", none, none, .entrust, "邀请", "有关单位代表或者个人参加"⟩
theorem rule_059b6c9e0ed7_22 (e : Evidence) (c : Claim) :
    review check_059b6c9e0ed7_22 e c = .supported ↔ supported check_059b6c9e0ed7_22 e c :=
  supported_iff check_059b6c9e0ed7_22 e c
example : tests check_059b6c9e0ed7_22 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《宁波市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161f3ff361f1ab2
原文节选
第三十条（节选）　区域性、行业性工资集体协议草案可以组织召开区域、行业职工代表大会，
可选议事与提交程序
-/
def check_724d51797d69_30 : Rule := ⟨"区域性、行业性工资集体协议草案", none, none, .convene, "组织召开", "区域、行业职工代表大会"⟩
theorem rule_724d51797d69_30 (e : Evidence) (c : Claim) :
    review check_724d51797d69_30 e c = .supported ↔ supported check_724d51797d69_30 e c :=
  supported_iff check_724d51797d69_30 e c
example : tests check_724d51797d69_30 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《宁波市停车场规划建设和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cdccd2b3e
原文节选
第十三条（节选）　道路规划红线预留地符合临时停车场建设条件的，经国土资源主管部门或者建设主管部门同意，并依法办理规划许可手续后，可以实施临时停车场建设。
可选办理方式
-/
def check_26dac7a75827_13 : Rule := ⟨"道路规划红线预留地符合临时停车场建设条件的，经国土资源主管部门或者建设主管部门同意，并依法办理规划许可手续后，", none, none, .method, "实施", "临时停车场建设"⟩
theorem rule_26dac7a75827_13 (e : Evidence) (c : Claim) :
    review check_26dac7a75827_13 e c = .supported ↔ supported check_26dac7a75827_13 e c :=
  supported_iff check_26dac7a75827_13 e c
example : tests check_26dac7a75827_13 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《宁波市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cd92b2b3a
原文节选
第四十六条（节选）　各县（市）和镇海区、北仑区人民政府可以根据本条例及管理实际，制定有关区域出租汽车经营管理的相关规定。
可选组织及规划
-/
def check_3235b669d0ec_46 : Rule := ⟨"各县（市）和镇海区、北仑区人民政府", none, some "根据本条例及管理实际", .organization, "制定", "有关区域出租汽车经营管理的相关规定"⟩
theorem rule_3235b669d0ec_46 (e : Evidence) (c : Claim) :
    review check_3235b669d0ec_46 e c = .supported ↔ supported check_3235b669d0ec_46 e c :=
  supported_iff check_3235b669d0ec_46 e c
example : tests check_3235b669d0ec_46 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《宁波市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ab51d6da5
原文节选
第十四条（节选）　市总工会、团市委、市妇联等人民团体可以组织起草相关领域的地方性法规草案，
可选组织及规划
-/
def check_ff1c158752a9_14 : Rule := ⟨"市总工会、团市委、市妇联等人民团体", none, none, .organization, "组织", "起草相关领域的地方性法规草案"⟩
theorem rule_ff1c158752a9_14 (e : Evidence) (c : Claim) :
    review check_ff1c158752a9_14 e c = .supported ↔ supported check_ff1c158752a9_14 e c :=
  supported_iff check_ff1c158752a9_14 e c
example : tests check_ff1c158752a9_14 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《宁波市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ab51d6da5
原文节选
第二十四条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_ff1c158752a9_24 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_ff1c158752a9_24 (e : Evidence) (c : Claim) :
    review check_ff1c158752a9_24 e c = .supported ↔ supported check_ff1c158752a9_24 e c :=
  supported_iff check_ff1c158752a9_24 e c
example : tests check_ff1c158752a9_24 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《宁波市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ab51d6da5
原文节选
第二十六条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_ff1c158752a9_26 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_ff1c158752a9_26 (e : Evidence) (c : Claim) :
    review check_ff1c158752a9_26 e c = .supported ↔ supported check_ff1c158752a9_26 e c :=
  supported_iff check_ff1c158752a9_26 e c
example : tests check_ff1c158752a9_26 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《宁波市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ab51d6da5
原文节选
第三十七条（节选）　常务委员会会议审议地方性法规案时，根据需要，可以召开联组会议或者全体会议进行审议，
可选议事与提交程序
-/
def check_ff1c158752a9_37 : Rule := ⟨"常务委员会会议审议地方性法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议进行审议"⟩
theorem rule_ff1c158752a9_37 (e : Evidence) (c : Claim) :
    review check_ff1c158752a9_37 e c = .supported ↔ supported check_ff1c158752a9_37 e c :=
  supported_iff check_ff1c158752a9_37 e c
example : tests check_ff1c158752a9_37 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《宁波市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ab51d6da5
原文节选
第四十八条（节选）　对多件地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_ff1c158752a9_48 : Rule := ⟨"对多件地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_ff1c158752a9_48 (e : Evidence) (c : Claim) :
    review check_ff1c158752a9_48 e c = .supported ↔ supported check_ff1c158752a9_48 e c :=
  supported_iff check_ff1c158752a9_48 e c
example : tests check_ff1c158752a9_48 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《宁波市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f36aee1401bd3
原文节选
第三十二条（节选）　符合法律法规规定，涉及变更土地开发强度或者用地性质的，可以依法申请变更。
可选申请及提议
-/
def check_f29068d5e79f_32 : Rule := ⟨"符合法律法规规定，涉及变更土地开发强度或者用地性质的，", none, some "依法", .request, "申请", "变更"⟩
theorem rule_f29068d5e79f_32 (e : Evidence) (c : Claim) :
    review check_f29068d5e79f_32 e c = .supported ↔ supported check_f29068d5e79f_32 e c :=
  supported_iff check_f29068d5e79f_32 e c
example : tests check_f29068d5e79f_32 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《宁波市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f36aee1401bd3
原文节选
第三十七条（节选）　城市更新项目涉及历史建筑、工业遗产利用的，在保持原有外观风貌、典型构件的基础上，可以依法通过加建、改建或者增加设施等方式实施改造，
可选办理方式
-/
def check_f29068d5e79f_37 : Rule := ⟨"城市更新项目涉及历史建筑、工业遗产利用的，在保持原有外观风貌、典型构件的基础上，", none, some "依法", .method, "通过", "加建、改建或者增加设施等方式实施改造"⟩
theorem rule_f29068d5e79f_37 (e : Evidence) (c : Claim) :
    review check_f29068d5e79f_37 e c = .supported ↔ supported check_f29068d5e79f_37 e c :=
  supported_iff check_f29068d5e79f_37 e c
example : tests check_f29068d5e79f_37 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《宁波市征收集体所有土地房屋补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9216b9d34d0d
原文节选
第四十八条（节选）　被补偿人在征地房屋补偿安置方案载明的征地房屋补偿安置协议签约期限内签订协议，并在协议约定期限内腾退土地和房屋的，可以给予签约腾退奖励。
可选办理方式
-/
def check_1c9aab94460e_48 : Rule := ⟨"被补偿人在征地房屋补偿安置方案载明的征地房屋补偿安置协议签约期限内签订协议，并在协议约定期限内腾退土地和房屋的，", none, none, .method, "给予", "签约腾退奖励"⟩
theorem rule_1c9aab94460e_48 (e : Evidence) (c : Claim) :
    review check_1c9aab94460e_48 e c = .supported ↔ supported check_1c9aab94460e_48 e c :=
  supported_iff check_1c9aab94460e_48 e c
example : tests check_1c9aab94460e_48 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《宁波市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de165e9b10eca
原文节选
第十三条（节选）　国家机关、人民团体、群众团体、企业事业单位、村（居）民委员会以及其他组织，可以根据实际需要成立志愿服务团队。
可选组织及规划
-/
def check_47fe2886eb36_13 : Rule := ⟨"国家机关、人民团体、群众团体、企业事业单位、村（居）民委员会以及其他组织，", none, some "根据实际需要", .organization, "成立", "志愿服务团队"⟩
theorem rule_47fe2886eb36_13 (e : Evidence) (c : Claim) :
    review check_47fe2886eb36_13 e c = .supported ↔ supported check_47fe2886eb36_13 e c :=
  supported_iff check_47fe2886eb36_13 e c
example : tests check_47fe2886eb36_13 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《宁波市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de165e9b10eca
原文节选
第三十八条（节选）　志愿服务组织、志愿服务团队可以根据国家、省、市有关规定建立志愿者星级评定制度，
可选组织及规划
-/
def check_47fe2886eb36_38 : Rule := ⟨"志愿服务组织、志愿服务团队", none, some "根据国家、省、市有关规定", .organization, "建立", "志愿者星级评定制度"⟩
theorem rule_47fe2886eb36_38 (e : Evidence) (c : Claim) :
    review check_47fe2886eb36_38 e c = .supported ↔ supported check_47fe2886eb36_38 e c :=
  supported_iff check_47fe2886eb36_38 e c
example : tests check_47fe2886eb36_38 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《宁波市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280aa8334be5
原文节选
第七条（节选）　设立实施高级中等教育的民办学校，市教育行政部门可以委托县（市）教育行政部门实施审批。
可选委托、授权及邀请
-/
def check_3ee3c60b51c1_7 : Rule := ⟨"设立实施高级中等教育的民办学校，市教育行政部门", none, none, .entrust, "委托", "县（市）教育行政部门实施审批"⟩
theorem rule_3ee3c60b51c1_7 (e : Evidence) (c : Claim) :
    review check_3ee3c60b51c1_7 e c = .supported ↔ supported check_3ee3c60b51c1_7 e c :=
  supported_iff check_3ee3c60b51c1_7 e c
example : tests check_3ee3c60b51c1_7 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《宁波市气候资源开发利用和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e50a771b1
原文节选
第二十四条（节选）　列入国家和省可再生能源产业发展指导目录的太阳能、风能等气候资源开发利用项目，可以按照国家和省有关规定享受优惠政策。
可选办理方式
-/
def check_ef22c24a3374_24 : Rule := ⟨"列入国家和省可再生能源产业发展指导目录的太阳能、风能等气候资源开发利用项目，", none, some "按照国家和省有关规定", .method, "享受", "优惠政策"⟩
theorem rule_ef22c24a3374_24 (e : Evidence) (c : Claim) :
    review check_ef22c24a3374_24 e c = .supported ↔ supported check_ef22c24a3374_24 e c :=
  supported_iff check_ef22c24a3374_24 e c
example : tests check_ef22c24a3374_24 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《宁波市水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c120c2a80
原文节选
第十八条（节选）　在市城市规划区内取用地下水，水行政主管部门可以委托市城市管理部门依据地下水开发利用规划实施取水许可审批、发证和管理。
可选委托、授权及邀请
-/
def check_684860845023_18 : Rule := ⟨"在市城市规划区内取用地下水，水行政主管部门", none, none, .entrust, "委托", "市城市管理部门依据地下水开发利用规划实施取水许可审批、发证和管理"⟩
theorem rule_684860845023_18 (e : Evidence) (c : Claim) :
    review check_684860845023_18 e c = .supported ↔ supported check_684860845023_18 e c :=
  supported_iff check_684860845023_18 e c
example : tests check_684860845023_18 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《宁波市甬江奉化江余姚江河道管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1f2f67bd2508
原文节选
第十二条（节选）　在三江河道两岸有条件的区域可以结合周边环境需求，建设人工湿地、慢行步道等公共设施。
可选组织及规划
-/
def check_786be5bc8a2a_12 : Rule := ⟨"在三江河道两岸有条件的区域", none, some "结合周边环境需求", .organization, "建设", "人工湿地、慢行步道等公共设施"⟩
theorem rule_786be5bc8a2a_12 (e : Evidence) (c : Claim) :
    review check_786be5bc8a2a_12 e c = .supported ↔ supported check_786be5bc8a2a_12 e c :=
  supported_iff check_786be5bc8a2a_12 e c
example : tests check_786be5bc8a2a_12 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《宁波市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bb8bd7eb789c
原文节选
第二十一条（节选）　电梯使用年限超过十五年，或者电梯遭受水浸、火灾、雷击、地震等灾害，可能影响电梯安全运行的，电梯使用单位可以委托电梯检验、检测机构进行安全评估；
可选委托、授权及邀请
-/
def check_9d4dc449bf19_21 : Rule := ⟨"电梯使用年限超过十五年，或者电梯遭受水浸、火灾、雷击、地震等灾害，可能影响电梯安全运行的，电梯使用单位", none, none, .entrust, "委托", "电梯检验、检测机构进行安全评估"⟩
theorem rule_9d4dc449bf19_21 (e : Evidence) (c : Claim) :
    review check_9d4dc449bf19_21 e c = .supported ↔ supported check_9d4dc449bf19_21 e c :=
  supported_iff check_9d4dc449bf19_21 e c
example : tests check_9d4dc449bf19_21 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《宁波市职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bf15db7379ad
原文节选
第十六条（节选）　企业委托职业院校开发新产品、新技术、新工艺发生的研究开发费用，可以按照国家规定享受企业所得税优惠。
可选办理方式
-/
def check_e16403980e23_16 : Rule := ⟨"企业委托职业院校开发新产品、新技术、新工艺发生的研究开发费用，", none, some "按照国家规定", .method, "享受", "企业所得税优惠"⟩
theorem rule_e16403980e23_16 (e : Evidence) (c : Claim) :
    review check_e16403980e23_16 e c = .supported ↔ supported check_e16403980e23_16 e c :=
  supported_iff check_e16403980e23_16 e c
example : tests check_e16403980e23_16 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
