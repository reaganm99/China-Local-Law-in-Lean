import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《昆明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655f57d60486f
原文节选
第九条（节选）　公民、法人或者其他组织可以向常务委员会提出立法建议。
主体许可行为
-/
def check_ad2f08168a05_9 : Rule := ⟨.may, none, some "公民、法人或者其他组织", "向常务委员会提出立法建议"⟩
theorem rule_ad2f08168a05_9 (x : Request) :
    basis check_ad2f08168a05_9 x = .allowed ↔ established check_ad2f08168a05_9 x :=
  basis_iff check_ad2f08168a05_9 x
example : tests check_ad2f08168a05_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《昆明市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904ddae14469c
原文节选
第六十九条（节选）　调查委员会可以聘请有关专家、学者参加调查或咨询工作。
主体许可行为
-/
def check_2a43a59234a9_69 : Rule := ⟨.may, none, some "调查委员会", "聘请有关专家、学者参加调查或咨询工作"⟩
theorem rule_2a43a59234a9_69 (x : Request) :
    basis check_2a43a59234a9_69 x = .allowed ↔ established check_2a43a59234a9_69 x :=
  basis_iff check_2a43a59234a9_69 x
example : tests check_2a43a59234a9_69 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《昆明市人民防空工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c909689477dbf
原文节选
第十三条（节选）　建设单位按照人民防空工程建设专项规划要求修建或者自愿修建较高防护等级人民防空工程的，市、县（市、区）人民政府可以给予相应资金或者政策支持。
条件许可行为
-/
def check_f9dae1a85e8b_13 : Rule := ⟨.may, some "建设单位按照人民防空工程建设专项规划要求修建或者自愿修建较高防护等级人民防空工程的", some "市、县（市、区）人民政府", "给予相应资金或者政策支持"⟩
theorem rule_f9dae1a85e8b_13 (x : Request) :
    basis check_f9dae1a85e8b_13 x = .allowed ↔ established check_f9dae1a85e8b_13 x :=
  basis_iff check_f9dae1a85e8b_13 x
example : tests check_f9dae1a85e8b_13 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《昆明市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171e802c78c0f6d
原文节选
第十条（节选）　任何单位和个人有权对破坏、损害历史文化名城的行为进行劝阻和举报。
主体权利行使
-/
def check_1fb030bb8a9d_10 : Rule := ⟨.right, none, some "任何单位和个人", "对破坏、损害历史文化名城的行为进行劝阻和举报"⟩
theorem rule_1fb030bb8a9d_10 (x : Request) :
    basis check_1fb030bb8a9d_10 x = .entitled ↔ established check_1fb030bb8a9d_10 x :=
  basis_iff check_1fb030bb8a9d_10 x
example : tests check_1fb030bb8a9d_10 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《昆明市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dc15587cf668b
原文节选
第三十三条（节选）　供用水双方对结算水表准确度有异议的，可以向有资质的法定计量检定机构申请检定。
条件许可行为
-/
def check_bc9b53592022_33 : Rule := ⟨.may, some "供用水双方对结算水表准确度有异议的", none, "向有资质的法定计量检定机构申请检定"⟩
theorem rule_bc9b53592022_33 (x : Request) :
    basis check_bc9b53592022_33 x = .allowed ↔ established check_bc9b53592022_33 x :=
  basis_iff check_bc9b53592022_33 x
example : tests check_bc9b53592022_33 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《昆明市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f9ec4731b
原文节选
第三十四条（节选）　当事人对城市管理综合行政执法部门作出的具体行政行为不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_e0b7f11ad147_34 : Rule := ⟨.may, some "当事人对城市管理综合行政执法部门作出的具体行政行为不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_e0b7f11ad147_34 (x : Request) :
    basis check_e0b7f11ad147_34 x = .allowed ↔ established check_e0b7f11ad147_34 x :=
  basis_iff check_e0b7f11ad147_34 x
example : tests check_e0b7f11ad147_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《昆明市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016680f168330583
原文节选
第三十八条（节选）　城市轨道交通建设经营单位可以根据需要设置边界警示标志。
主体许可行为
-/
def check_9fe057337e06_38 : Rule := ⟨.may, none, some "城市轨道交通建设经营单位", "根据需要设置边界警示标志"⟩
theorem rule_9fe057337e06_38 (x : Request) :
    basis check_9fe057337e06_38 x = .allowed ↔ established check_9fe057337e06_38 x :=
  basis_iff check_9fe057337e06_38 x
example : tests check_9fe057337e06_38 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《昆明市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c582ee0659
原文节选
第六条（节选）　任何单位和个人有权对侵占、损坏城市道路的行为进行监督、举报和投诉。
主体权利行使
-/
def check_683f3652a228_6 : Rule := ⟨.right, none, some "任何单位和个人", "对侵占、损坏城市道路的行为进行监督、举报和投诉"⟩
theorem rule_683f3652a228_6 (x : Request) :
    basis check_683f3652a228_6 x = .entitled ↔ established check_683f3652a228_6 x :=
  basis_iff check_683f3652a228_6 x
example : tests check_683f3652a228_6 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《昆明市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d22b5222a1c
原文节选
第六条（节选）　任何单位和个人有权对损毁树木、破坏绿地及绿化设施的行为进行制止和举报。
主体权利行使
-/
def check_9068056a7dfd_6 : Rule := ⟨.right, none, some "任何单位和个人", "对损毁树木、破坏绿地及绿化设施的行为进行制止和举报"⟩
theorem rule_9068056a7dfd_6 (x : Request) :
    basis check_9068056a7dfd_6 x = .entitled ↔ established check_9068056a7dfd_6 x :=
  basis_iff check_9068056a7dfd_6 x
example : tests check_9068056a7dfd_6 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《昆明市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d2499962fa7
原文节选
第十条（节选）　任何单位和个人有权对污染大气环境的行为进行举报。
主体权利行使
-/
def check_2de1d706e95b_10 : Rule := ⟨.right, none, some "任何单位和个人", "对污染大气环境的行为进行举报"⟩
theorem rule_2de1d706e95b_10 (x : Request) :
    basis check_2de1d706e95b_10 x = .entitled ↔ established check_2de1d706e95b_10 x :=
  basis_iff check_2de1d706e95b_10 x
example : tests check_2de1d706e95b_10 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《昆明市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d2499962fa7
原文节选
第三十二条（节选）　生态环境主管部门会同相关部门可以在机动车集中停放地、维修地和重型汽车使用地对在用机动车的大气污染物排放状况、排放控制系统运行情况进行监督抽测。
主体许可行为
-/
def check_2de1d706e95b_32 : Rule := ⟨.may, none, some "生态环境主管部门会同相关部门", "在机动车集中停放地、维修地和重型汽车使用地对在用机动车的大气污染物排放状况、排放控制系统运行情况进行监督抽测"⟩
theorem rule_2de1d706e95b_32 (x : Request) :
    basis check_2de1d706e95b_32 x = .allowed ↔ established check_2de1d706e95b_32 x :=
  basis_iff check_2de1d706e95b_32 x
example : tests check_2de1d706e95b_32 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《昆明市工资支付条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9196f4872763
原文节选
第三十七条（节选）　当事人不服劳动人事争议仲裁裁决的，可以向人民法院提起诉讼。
条件许可行为
-/
def check_3aa9a383fe68_37 : Rule := ⟨.may, some "当事人不服劳动人事争议仲裁裁决的", none, "向人民法院提起诉讼"⟩
theorem rule_3aa9a383fe68_37 (x : Request) :
    basis check_3aa9a383fe68_37 x = .allowed ↔ established check_3aa9a383fe68_37 x :=
  basis_iff check_3aa9a383fe68_37 x
example : tests check_3aa9a383fe68_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《昆明市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016680e03b6f05f4
原文节选
第二十九条（节选）　公民有权劝阻、制止不文明行为。
主体权利行使
-/
def check_7299504fe63b_29 : Rule := ⟨.right, none, some "公民", "劝阻、制止不文明行为"⟩
theorem rule_7299504fe63b_29 (x : Request) :
    basis check_7299504fe63b_29 x = .entitled ↔ established check_7299504fe63b_29 x :=
  basis_iff check_7299504fe63b_29 x
example : tests check_7299504fe63b_29 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《昆明市机动车客运行业治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d327ed125d
原文节选
第二十条（节选）　当事人对公安部门作出的行政处罚决定不服的，可以依法申请复议或者向人民法院提起诉讼。
条件许可行为
-/
def check_2ef9a32d987f_20 : Rule := ⟨.may, some "当事人对公安部门作出的行政处罚决定不服的", none, "依法申请复议或者向人民法院提起诉讼"⟩
theorem rule_2ef9a32d987f_20 (x : Request) :
    basis check_2ef9a32d987f_20 x = .allowed ↔ established check_2ef9a32d987f_20 x :=
  basis_iff check_2ef9a32d987f_20 x
example : tests check_2ef9a32d987f_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《昆明市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8447d173c
原文节选
第十八条（节选）　单位和个人可以向人才服务机构申请寄存、托管人事档案。
主体许可行为
-/
def check_89fe06818301_18 : Rule := ⟨.may, none, some "单位和个人", "向人才服务机构申请寄存、托管人事档案"⟩
theorem rule_89fe06818301_18 (x : Request) :
    basis check_89fe06818301_18 x = .allowed ↔ established check_89fe06818301_18 x :=
  basis_iff check_89fe06818301_18 x
example : tests check_89fe06818301_18 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《昆明市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e80767273e
原文节选
第十条（节选）　非营利性民办学校可以用非教学设施、学校学费收费权、知识产权作抵押或者质押；
主体许可行为
-/
def check_21dfa473474e_10 : Rule := ⟨.may, none, some "非营利性民办学校", "用非教学设施、学校学费收费权、知识产权作抵押或者质押"⟩
theorem rule_21dfa473474e_10 (x : Request) :
    basis check_21dfa473474e_10 x = .allowed ↔ established check_21dfa473474e_10 x :=
  basis_iff check_21dfa473474e_10 x
example : tests check_21dfa473474e_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《昆明市清水海保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1d58d629c8
原文节选
第八条（节选）　任何单位和个人有权对污染清水海水源和破坏相关设施的行为进行举报。
主体权利行使
-/
def check_09c65fb6cccb_8 : Rule := ⟨.right, none, some "任何单位和个人", "对污染清水海水源和破坏相关设施的行为进行举报"⟩
theorem rule_09c65fb6cccb_8 (x : Request) :
    basis check_09c65fb6cccb_8 x = .entitled ↔ established check_09c65fb6cccb_8 x :=
  basis_iff check_09c65fb6cccb_8 x
example : tests check_09c65fb6cccb_8 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《昆明市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8197d274f
原文节选
第三十一条（节选）　当事人对行政处罚不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_9134a8b2eaa8_31 : Rule := ⟨.may, some "当事人对行政处罚不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_9134a8b2eaa8_31 (x : Request) :
    basis check_9134a8b2eaa8_31 x = .allowed ↔ established check_9134a8b2eaa8_31 x :=
  basis_iff check_9134a8b2eaa8_31 x
example : tests check_9134a8b2eaa8_31 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《昆明市献血条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643ad764fc6047
原文节选
第二十条（节选）　符合免交临床用血费用条件的，可以在就诊医疗机构予以报销；
条件许可行为
-/
def check_3ec540925055_20 : Rule := ⟨.may, some "符合免交临床用血费用条件的", none, "在就诊医疗机构予以报销"⟩
theorem rule_3ec540925055_20 (x : Request) :
    basis check_3ec540925055_20 x = .allowed ↔ established check_3ec540925055_20 x :=
  basis_iff check_3ec540925055_20 x
example : tests check_3ec540925055_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《昆明市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180922705505945
原文节选
第四十二条（节选）　任何组织和个人有权对侵害社会医疗保险基金的违法违规行为进行举报、投诉。
主体权利行使
-/
def check_b32455d340b4_42 : Rule := ⟨.right, none, some "任何组织和个人", "对侵害社会医疗保险基金的违法违规行为进行举报、投诉"⟩
theorem rule_b32455d340b4_42 (x : Request) :
    basis check_b32455d340b4_42 x = .entitled ↔ established check_b32455d340b4_42 x :=
  basis_iff check_b32455d340b4_42 x
example : tests check_b32455d340b4_42 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《昆明市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c
原文节选
第五十五条（节选）　当事人不履行协议或者存在其他争议的，可以向人民法院提起诉讼。
条件许可行为
-/
def check_fbea430a187b_55 : Rule := ⟨.may, some "当事人不履行协议或者存在其他争议的", none, "向人民法院提起诉讼"⟩
theorem rule_fbea430a187b_55 (x : Request) :
    basis check_fbea430a187b_55 x = .allowed ↔ established check_fbea430a187b_55 x :=
  basis_iff check_fbea430a187b_55 x
example : tests check_fbea430a187b_55 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《昆明市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c
原文节选
第六十九条（节选）　当事人对交通技术监控设备记录的违法行为无异议的，可以通过互联网自助处理并缴纳罚款。
条件许可行为
-/
def check_fbea430a187b_69 : Rule := ⟨.may, some "当事人对交通技术监控设备记录的违法行为无异议的", none, "通过互联网自助处理并缴纳罚款"⟩
theorem rule_fbea430a187b_69 (x : Request) :
    basis check_fbea430a187b_69 x = .allowed ↔ established check_fbea430a187b_69 x :=
  basis_iff check_fbea430a187b_69 x
example : tests check_fbea430a187b_69 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《昆明市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01634e3ad533439a
原文节选
第二十条（节选）　符合文化产业发展优惠政策的，可以使用文化产业发展专项资金予以扶持。
条件许可行为
-/
def check_7574ffbe1e09_20 : Rule := ⟨.may, some "符合文化产业发展优惠政策的", none, "使用文化产业发展专项资金予以扶持"⟩
theorem rule_7574ffbe1e09_20 (x : Request) :
    basis check_7574ffbe1e09_20 x = .allowed ↔ established check_7574ffbe1e09_20 x :=
  basis_iff check_7574ffbe1e09_20 x
example : tests check_7574ffbe1e09_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
