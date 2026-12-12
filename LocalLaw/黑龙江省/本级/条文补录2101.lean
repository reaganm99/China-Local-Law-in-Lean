import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《中国（黑龙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6050efd54c5d
原文节选
第十四条（节选）　各片区管理机构根据建设发展需要，可以依法向省、各片区所在地设区的市的人民政府申请行使有关经济管理权限。
许可条件与完整事项
-/
def check_113d7b3ae463_14 : Rule := ⟨.may, some "各片区管理机构根据建设发展需要", none, .none, "依法向省、各片区所在地设区的市的人民政府申请行使有关经济管理权限"⟩
theorem rule_113d7b3ae463_14 (e : Evidence) :
    review check_113d7b3ae463_14 e = .allowed ↔ established check_113d7b3ae463_14 e :=
  established_iff check_113d7b3ae463_14 e
example : tests check_113d7b3ae463_14 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《黑龙江省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b36d45c51
原文节选
第二条（节选）　省人民代表大会根据需要，可以设立若干专门委员会。
许可条件与完整事项
-/
def check_0637f9d1bc83_2 : Rule := ⟨.may, some "省人民代表大会根据需要", none, .none, "设立若干专门委员会"⟩
theorem rule_0637f9d1bc83_2 (e : Evidence) :
    review check_0637f9d1bc83_2 e = .allowed ↔ established check_0637f9d1bc83_2 e :=
  established_iff check_0637f9d1bc83_2 e
example : tests check_0637f9d1bc83_2 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《黑龙江省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b36d45c51
原文节选
第三十三条（节选）　专门委员会审议议案、讨论问题时，可以要求省人民政府有关部门、省高级人民法院、省人民检察院派员到会听取意见，回答询问。
许可条件与完整事项
-/
def check_0637f9d1bc83_33 : Rule := ⟨.may, some "专门委员会审议议案、讨论问题时", none, .none, "要求省人民政府有关部门、省高级人民法院、省人民检察院派员到会听取意见，回答询问"⟩
theorem rule_0637f9d1bc83_33 (e : Evidence) :
    review check_0637f9d1bc83_33 e = .allowed ↔ established check_0637f9d1bc83_33 e :=
  established_iff check_0637f9d1bc83_33 e
example : tests check_0637f9d1bc83_33 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《黑龙江省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b36d45c51
原文节选
第三十五条（节选）　专门委员会可以建立主任办公会议制度，主任办公会议由主任委员、副主任委员组成。
许可条件与完整事项
-/
def check_0637f9d1bc83_35 : Rule := ⟨.may, none, some "专门委员会", .none, "建立主任办公会议制度，主任办公会议由主任委员、副主任委员组成"⟩
theorem rule_0637f9d1bc83_35 (e : Evidence) :
    review check_0637f9d1bc83_35 e = .allowed ↔ established check_0637f9d1bc83_35 e :=
  established_iff check_0637f9d1bc83_35 e
example : tests check_0637f9d1bc83_35 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《黑龙江省人民代表大会常务委员会人事任免条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b26a21e07dde
原文节选
第二十二条（节选）　省人大常委会可以通过适当形式，向由其任命的国家机关工作人员颁发任命书。
许可条件与方式
-/
def check_95416d903dba_22 : Rule := ⟨.may, none, some "省人大常委会", .method "通过适当形式", "向由其任命的国家机关工作人员颁发任命书"⟩
theorem rule_95416d903dba_22 (e : Evidence) :
    review check_95416d903dba_22 e = .allowed ↔ established check_95416d903dba_22 e :=
  established_iff check_95416d903dba_22 e
example : tests check_95416d903dba_22 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894937b9952116
原文节选
第二十二条（节选）　主任会议根据工作需要，可以委托常务委员会的工作部门、办公厅起草议案草案，并向常务委员会会议作说明。
许可条件与完整事项
-/
def check_7e6495edd671_22 : Rule := ⟨.may, some "主任会议根据工作需要", none, .none, "委托常务委员会的工作部门、办公厅起草议案草案，并向常务委员会会议作说明"⟩
theorem rule_7e6495edd671_22 (e : Evidence) :
    review check_7e6495edd671_22 e = .allowed ↔ established check_7e6495edd671_22 e :=
  established_iff check_7e6495edd671_22 e
example : tests check_7e6495edd671_22 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《黑龙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894937b9952116
原文节选
第二十八条（节选）　常务委员会联组会议可以听取和审议专门委员会对议案审议意见的汇报，对会议议题进行讨论。
许可条件与完整事项
-/
def check_7e6495edd671_28 : Rule := ⟨.may, none, some "常务委员会联组会议", .none, "听取和审议专门委员会对议案审议意见的汇报，对会议议题进行讨论"⟩
theorem rule_7e6495edd671_28 (e : Evidence) :
    review check_7e6495edd671_28 e = .allowed ↔ established check_7e6495edd671_28 e :=
  established_iff check_7e6495edd671_28 e
example : tests check_7e6495edd671_28 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《黑龙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894937b9952116
原文节选
第三十八条（节选）　常务委员会全体会议听取报告后，可以由分组会议和联组会议进行审议。
许可条件与完整事项
-/
def check_7e6495edd671_38 : Rule := ⟨.may, some "常务委员会全体会议听取报告后", none, .none, "由分组会议和联组会议进行审议"⟩
theorem rule_7e6495edd671_38 (e : Evidence) :
    review check_7e6495edd671_38 e = .allowed ↔ established check_7e6495edd671_38 e :=
  established_iff check_7e6495edd671_38 e
example : tests check_7e6495edd671_38 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《黑龙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601c9e51f43f8
原文节选
第二十一条（节选）　主席团可以召开大会全体会议，组织代表进行大会发言，就议案和有关报告发表意见。
许可条件与完整事项
-/
def check_812790524f39_21 : Rule := ⟨.may, none, some "主席团", .none, "召开大会全体会议，组织代表进行大会发言，就议案和有关报告发表意见"⟩
theorem rule_812790524f39_21 (e : Evidence) :
    review check_812790524f39_21 e = .allowed ↔ established check_812790524f39_21 e :=
  established_iff check_812790524f39_21 e
example : tests check_812790524f39_21 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《黑龙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601c9e51f43f8
原文节选
第二十八条（节选）　省人民代表大会举行会议时，秘书处和有关的代表团可以根据需要，为少数民族代表提供翻译。
许可条件与完整事项
-/
def check_812790524f39_28 : Rule := ⟨.may, some "省人民代表大会举行会议时", some "秘书处和有关的代表团", .none, "根据需要，为少数民族代表提供翻译"⟩
theorem rule_812790524f39_28 (e : Evidence) :
    review check_812790524f39_28 e = .allowed ↔ established check_812790524f39_28 e :=
  established_iff check_812790524f39_28 e
example : tests check_812790524f39_28 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《黑龙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601c9e51f43f8
原文节选
第五十八条（节选）　省人民代表大会认为必要，可以组织关于特定问题的调查委员会。
许可条件与完整事项
-/
def check_812790524f39_58 : Rule := ⟨.may, some "省人民代表大会认为必要", none, .none, "组织关于特定问题的调查委员会"⟩
theorem rule_812790524f39_58 (e : Evidence) :
    review check_812790524f39_58 e = .allowed ↔ established check_812790524f39_58 e :=
  established_iff check_812790524f39_58 e
example : tests check_812790524f39_58 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《黑龙江省企业事业单位职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfd6b21eba
原文节选
第十一条（节选）　联席会议可以邀请单位有关人员参加。
许可条件与完整事项
-/
def check_6093593b1cdf_11 : Rule := ⟨.may, none, some "联席会议", .none, "邀请单位有关人员参加"⟩
theorem rule_6093593b1cdf_11 (e : Evidence) :
    review check_6093593b1cdf_11 e = .allowed ↔ established check_6093593b1cdf_11 e :=
  established_iff check_6093593b1cdf_11 e
example : tests check_6093593b1cdf_11 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《黑龙江省企业事业单位职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfd6b21eba
原文节选
第十六条（节选）　职工代表可以连选连任，每届任期与职工代表大会任期相同。
许可条件与完整事项
-/
def check_6093593b1cdf_16 : Rule := ⟨.may, none, some "职工代表", .none, "连选连任，每届任期与职工代表大会任期相同"⟩
theorem rule_6093593b1cdf_16 (e : Evidence) :
    review check_6093593b1cdf_16 e = .allowed ↔ established check_6093593b1cdf_16 e :=
  established_iff check_6093593b1cdf_16 e
example : tests check_6093593b1cdf_16 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《黑龙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be99be9a64c11
原文节选
第三十五条（节选）　县级以上人民政府可以在区域评估的基础上，公布工业用地的准入条件和投资、能耗、环境、建设等标准。
许可条件与完整事项
-/
def check_d525f3e32ae3_35 : Rule := ⟨.may, none, some "县级以上人民政府", .none, "在区域评估的基础上，公布工业用地的准入条件和投资、能耗、环境、建设等标准"⟩
theorem rule_d525f3e32ae3_35 (e : Evidence) :
    review check_d525f3e32ae3_35 e = .allowed ↔ established check_d525f3e32ae3_35 e :=
  established_iff check_d525f3e32ae3_35 e
example : tests check_d525f3e32ae3_35 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《黑龙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be99be9a64c11
原文节选
第七十一条（节选）　县级以上人民政府可以在法定权限内制定外商投资促进和便利化政策措施，并对外公布。
许可条件与完整事项
-/
def check_d525f3e32ae3_71 : Rule := ⟨.may, none, some "县级以上人民政府", .none, "在法定权限内制定外商投资促进和便利化政策措施，并对外公布"⟩
theorem rule_d525f3e32ae3_71 (e : Evidence) :
    review check_d525f3e32ae3_71 e = .allowed ↔ established check_d525f3e32ae3_71 e :=
  established_iff check_d525f3e32ae3_71 e
example : tests check_d525f3e32ae3_71 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《黑龙江省住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac
原文节选
第三十四条（节选）　建设单位可以邀请物业服务人提前介入，就住宅物业的规划设计方案、配套设施建设、工程质量、设备运行管理等事项，提出与物业管理有关的建议。
许可条件与完整事项
-/
def check_e2ed5c52b1e0_34 : Rule := ⟨.may, none, some "建设单位", .none, "邀请物业服务人提前介入，就住宅物业的规划设计方案、配套设施建设、工程质量、设备运行管理等事项，提出与物业管理有关的建议"⟩
theorem rule_e2ed5c52b1e0_34 (e : Evidence) :
    review check_e2ed5c52b1e0_34 e = .allowed ↔ established check_e2ed5c52b1e0_34 e :=
  established_iff check_e2ed5c52b1e0_34 e
example : tests check_e2ed5c52b1e0_34 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《黑龙江省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a618b480b70
原文节选
第二十六条（节选）　各级人民政府可以组织、鼓励社会力量举办重要国内、国际体育赛事，逐步推动体育市场化。
许可条件与完整事项
-/
def check_bb38994544c2_26 : Rule := ⟨.may, none, some "各级人民政府", .none, "组织、鼓励社会力量举办重要国内、国际体育赛事，逐步推动体育市场化"⟩
theorem rule_bb38994544c2_26 (e : Evidence) :
    review check_bb38994544c2_26 e = .allowed ↔ established check_bb38994544c2_26 e :=
  established_iff check_bb38994544c2_26 e
example : tests check_bb38994544c2_26 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《黑龙江省促进大数据发展应用条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3c5afd12775
原文节选
第四十条（节选）　省和设区的市级人民政府可以根据本地区发展实际，编制本行政区域大数据发展应用规划。
许可条件与依据
-/
def check_c60da1b0126d_40 : Rule := ⟨.may, none, some "省和设区的市级人民政府", .basis "根据本地区发展实际", "编制本行政区域大数据发展应用规划"⟩
theorem rule_c60da1b0126d_40 (e : Evidence) :
    review check_c60da1b0126d_40 e = .allowed ↔ established check_c60da1b0126d_40 e :=
  established_iff check_c60da1b0126d_40 e
example : tests check_c60da1b0126d_40 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《黑龙江省促进旅游业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33430d2b01ce
原文节选
第三十一条（节选）　县级以上人民政府及其有关部门可以依托森林、温泉、冷矿泉等生态资源以及优质医疗卫生、中医药养生保健等资源，引导旅游企业和旅游投资者建设综合性康养基地，开发保健养生、旅居养老、健康养老、康复疗养等健康旅游产品，促进康养旅游与现有景区融合发展。
许可条件与完整事项
-/
def check_1d49744e4d96_31 : Rule := ⟨.may, none, some "县级以上人民政府及其有关部门", .none, "依托森林、温泉、冷矿泉等生态资源以及优质医疗卫生、中医药养生保健等资源，引导旅游企业和旅游投资者建设综合性康养基地，开发保健养生、旅居养老、健康养老、康复疗养等健康旅游产品，促进康养旅游与现有景区融合发展"⟩
theorem rule_1d49744e4d96_31 (e : Evidence) :
    review check_1d49744e4d96_31 e = .allowed ↔ established check_1d49744e4d96_31 e :=
  established_iff check_1d49744e4d96_31 e
example : tests check_1d49744e4d96_31 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《黑龙江省促进旅游业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33430d2b01ce
原文节选
第三十四条（节选）　省人民政府以及边境地区市级和县级人民政府可以按照国家有关规定，组织开展与邻近国家旅游方面的合作与交流，并提供良好的环境和服务。
许可条件与依据
-/
def check_1d49744e4d96_34 : Rule := ⟨.may, none, some "省人民政府以及边境地区市级和县级人民政府", .basis "按照国家有关规定", "组织开展与邻近国家旅游方面的合作与交流，并提供良好的环境和服务"⟩
theorem rule_1d49744e4d96_34 (e : Evidence) :
    review check_1d49744e4d96_34 e = .allowed ↔ established check_1d49744e4d96_34 e :=
  established_iff check_1d49744e4d96_34 e
example : tests check_1d49744e4d96_34 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《黑龙江省农产品气候品质评价促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018856008df76565
原文节选
第十三条（节选）　县级以上人民政府可以利用广播、电视、报刊、网络平台、手机客户端等开展农产品气候品质评价区域公用品牌宣传，为农业生产经营主体提供相关咨询服务，提高全社会对农产品气候品质评价的了解和认知。
许可条件与完整事项
-/
def check_d1fd2b37119a_13 : Rule := ⟨.may, none, some "县级以上人民政府", .none, "利用广播、电视、报刊、网络平台、手机客户端等开展农产品气候品质评价区域公用品牌宣传，为农业生产经营主体提供相关咨询服务，提高全社会对农产品气候品质评价的了解和认知"⟩
theorem rule_d1fd2b37119a_13 (e : Evidence) :
    review check_d1fd2b37119a_13 e = .allowed ↔ established check_d1fd2b37119a_13 e :=
  established_iff check_d1fd2b37119a_13 e
example : tests check_d1fd2b37119a_13 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《黑龙江省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2b00a47bd7
原文节选
第三十五条（节选）　农村公路管理机构可以聘任农村公路义务协管员，协助开展农村公路路政管理工作。
许可条件与完整事项
-/
def check_9f51e910a6a9_35 : Rule := ⟨.may, none, some "农村公路管理机构", .none, "聘任农村公路义务协管员，协助开展农村公路路政管理工作"⟩
theorem rule_9f51e910a6a9_35 (e : Evidence) :
    review check_9f51e910a6a9_35 e = .allowed ↔ established check_9f51e910a6a9_35 e :=
  established_iff check_9f51e910a6a9_35 e
example : tests check_9f51e910a6a9_35 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《黑龙江省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174b9d25b050c17
原文节选
第七条（节选）　县级以上人民政府可以结合实际，制定发展农村集体经济的政策措施。
许可条件与完整事项
-/
def check_dfdb2f762c2a_7 : Rule := ⟨.may, none, some "县级以上人民政府", .none, "结合实际，制定发展农村集体经济的政策措施"⟩
theorem rule_dfdb2f762c2a_7 (e : Evidence) :
    review check_dfdb2f762c2a_7 e = .allowed ↔ established check_dfdb2f762c2a_7 e :=
  established_iff check_dfdb2f762c2a_7 e
example : tests check_dfdb2f762c2a_7 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《黑龙江省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174b9d25b050c17
原文节选
第四十条（节选）　农村集体经济组织可以提取不超过本年度收益百分之二十五的公积公益金，用于发展集体经济、转增股本、弥补亏损和公益事业建设等。
许可条件与完整事项
-/
def check_dfdb2f762c2a_40 : Rule := ⟨.may, none, some "农村集体经济组织", .none, "提取不超过本年度收益百分之二十五的公积公益金，用于发展集体经济、转增股本、弥补亏损和公益事业建设等"⟩
theorem rule_dfdb2f762c2a_40 (e : Evidence) :
    review check_dfdb2f762c2a_40 e = .allowed ↔ established check_dfdb2f762c2a_40 e :=
  established_iff check_dfdb2f762c2a_40 e
example : tests check_dfdb2f762c2a_40 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《黑龙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c397b24226
原文节选
第五条（节选）　县级人力资源和社会保障行政部门根据劳动保障监察工作需要，可以在乡（镇）、街道、社区劳动保障事务所（工作站）配备劳动保障监察协管员。
许可条件与完整事项
-/
def check_87247e0a3ac6_5 : Rule := ⟨.may, some "县级人力资源和社会保障行政部门根据劳动保障监察工作需要", none, .none, "在乡（镇）、街道、社区劳动保障事务所（工作站）配备劳动保障监察协管员"⟩
theorem rule_87247e0a3ac6_5 (e : Evidence) :
    review check_87247e0a3ac6_5 e = .allowed ↔ established check_87247e0a3ac6_5 e :=
  established_iff check_87247e0a3ac6_5 e
example : tests check_87247e0a3ac6_5 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《黑龙江省县、乡两级人民代表大会代表选举工作实施细则》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017704d3a4801b2e
原文节选
第五十三条（节选）　选民有权罢免自己选出的代表。
行使条件与完整事项
-/
def check_187968d4aeae_53 : Rule := ⟨.right, none, some "选民", .none, "罢免自己选出的代表"⟩
theorem rule_187968d4aeae_53 (e : Evidence) :
    review check_187968d4aeae_53 e = .entitled ↔ established check_187968d4aeae_53 e :=
  established_iff check_187968d4aeae_53 e
example : tests check_187968d4aeae_53 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《黑龙江省反窃电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4ad43883efa
原文节选
第三十一条（节选）　电力行政管理部门根据工作需要，可以配备电力监督检查人员，行使电力监督检查权。
许可条件与完整事项
-/
def check_ad98c66443ab_31 : Rule := ⟨.may, some "电力行政管理部门根据工作需要", none, .none, "配备电力监督检查人员，行使电力监督检查权"⟩
theorem rule_ad98c66443ab_31 (e : Evidence) :
    review check_ad98c66443ab_31 e = .allowed ↔ established check_ad98c66443ab_31 e :=
  established_iff check_ad98c66443ab_31 e
example : tests check_ad98c66443ab_31 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《黑龙江省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467ad3ee906b7
原文节选
第二十六条（节选）　根据区域协调发展的需要，县级以上各级人民代表大会常务委员会可以建立备案审查协同工作机制，开展联动监督。
许可条件与完整事项
-/
def check_f488c3c61add_26 : Rule := ⟨.may, some "根据区域协调发展的需要", some "县级以上各级人民代表大会常务委员会", .none, "建立备案审查协同工作机制，开展联动监督"⟩
theorem rule_f488c3c61add_26 (e : Evidence) :
    review check_f488c3c61add_26 e = .allowed ↔ established check_f488c3c61add_26 e :=
  established_iff check_f488c3c61add_26 e
example : tests check_f488c3c61add_26 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《黑龙江省各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b20006f8e188b
原文节选
第二十五条（节选）　各市、县（市、区）人大常委会可以根据本地经济社会发展情况，规定重大民生工程、重大建设项目、重大投资项目的具体范围和规模标准。
许可条件与依据
-/
def check_bfd7338bf585_25 : Rule := ⟨.may, none, some "各市、县（市、区）人大常委会", .basis "根据本地经济社会发展情况", "规定重大民生工程、重大建设项目、重大投资项目的具体范围和规模标准"⟩
theorem rule_bfd7338bf585_25 (e : Evidence) :
    review check_bfd7338bf585_25 e = .allowed ↔ established check_bfd7338bf585_25 e :=
  established_iff check_bfd7338bf585_25 e
example : tests check_bfd7338bf585_25 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《黑龙江省哈尔滨新区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736efcc5ee01c0
原文节选
第十三条（节选）　新区管委会可以根据新区发展实际需要制定新区土地整备的具体办法，在土地开发整理等方面先行先试。
许可条件与完整事项
-/
def check_f25e31399f35_13 : Rule := ⟨.may, none, some "新区管委会", .none, "根据新区发展实际需要制定新区土地整备的具体办法，在土地开发整理等方面先行先试"⟩
theorem rule_f25e31399f35_13 (e : Evidence) :
    review check_f25e31399f35_13 e = .allowed ↔ established check_f25e31399f35_13 e :=
  established_iff check_f25e31399f35_13 e
example : tests check_f25e31399f35_13 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《黑龙江省哈尔滨新区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736efcc5ee01c0
原文节选
第二十七条（节选）　新区管委会可以采取多种方式组织开展招商引资工作；
许可条件与完整事项
-/
def check_f25e31399f35_27 : Rule := ⟨.may, none, some "新区管委会", .none, "采取多种方式组织开展招商引资工作"⟩
theorem rule_f25e31399f35_27 (e : Evidence) :
    review check_f25e31399f35_27 e = .allowed ↔ established check_f25e31399f35_27 e :=
  established_iff check_f25e31399f35_27 e
example : tests check_f25e31399f35_27 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《黑龙江省哈尔滨新区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736efcc5ee01c0
原文节选
第二十八条（节选）　新区管委会可以通过提供相关公共服务和保障等方式，与深圳等地区、国内外大型企业集团开展合作，建设产业园区。
许可条件与方式
-/
def check_f25e31399f35_28 : Rule := ⟨.may, none, some "新区管委会", .method "通过提供相关公共服务和保障等方式", "与深圳等地区、国内外大型企业集团开展合作，建设产业园区"⟩
theorem rule_f25e31399f35_28 (e : Evidence) :
    review check_f25e31399f35_28 e = .allowed ↔ established check_f25e31399f35_28 e :=
  established_iff check_f25e31399f35_28 e
example : tests check_f25e31399f35_28 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省哈尔滨新区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736efcc5ee01c0
原文节选
第四十三条（节选）　新区管委会可以采取政府购买服务的方式，将行政管理、社会事务管理中的服务性、技术性事项，依法委托给相关社会组织和企业承办。
许可条件与方式
-/
def check_f25e31399f35_43 : Rule := ⟨.may, none, some "新区管委会", .method "采取政府购买服务的方式", "将行政管理、社会事务管理中的服务性、技术性事项，依法委托给相关社会组织和企业承办"⟩
theorem rule_f25e31399f35_43 (e : Evidence) :
    review check_f25e31399f35_43 e = .allowed ↔ established check_f25e31399f35_43 e :=
  established_iff check_f25e31399f35_43 e
example : tests check_f25e31399f35_43 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f36493113d
原文节选
第九条（节选）　各级人民政府可以依托国土空间基础信息平台和国土空间规划实施监督信息系统，对国土空间规划实施情况开展动态监测、评估、预警和监管。
许可条件与完整事项
-/
def check_c35184502caf_9 : Rule := ⟨.may, none, some "各级人民政府", .none, "依托国土空间基础信息平台和国土空间规划实施监督信息系统，对国土空间规划实施情况开展动态监测、评估、预警和监管"⟩
theorem rule_c35184502caf_9 (e : Evidence) :
    review check_c35184502caf_9 e = .allowed ↔ established check_c35184502caf_9 e :=
  established_iff check_c35184502caf_9 e
example : tests check_c35184502caf_9 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《黑龙江省地方各级人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e871e340c4403
原文节选
第十四条（节选）　乡、民族乡、镇的人民代表大会代表根据实际需要，可以组成代表团。
许可条件与完整事项
-/
def check_84ad85b43a94_14 : Rule := ⟨.may, some "乡、民族乡、镇的人民代表大会代表根据实际需要", none, .none, "组成代表团"⟩
theorem rule_84ad85b43a94_14 (e : Evidence) :
    review check_84ad85b43a94_14 e = .allowed ↔ established check_84ad85b43a94_14 e :=
  established_iff check_84ad85b43a94_14 e
example : tests check_84ad85b43a94_14 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《黑龙江省地方各级人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e871e340c4403
原文节选
第五十一条（节选）　主任会议可以围绕经济社会发展和关系人民群众切身利益、社会普遍关注的问题，确定重点督促办理的代表建议、批评和意见。
许可条件与完整事项
-/
def check_84ad85b43a94_51 : Rule := ⟨.may, none, some "主任会议", .none, "围绕经济社会发展和关系人民群众切身利益、社会普遍关注的问题，确定重点督促办理的代表建议、批评和意见"⟩
theorem rule_84ad85b43a94_51 (e : Evidence) :
    review check_84ad85b43a94_51 e = .allowed ↔ established check_84ad85b43a94_51 e :=
  established_iff check_84ad85b43a94_51 e
example : tests check_84ad85b43a94_51 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《黑龙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cab51ef35c7
原文节选
第五十一条（节选）　重点区域外设区的市级人民政府可以根据大气污染防治需要，决定在其行政区域内执行重点区域大气污染防治措施。
许可条件与依据
-/
def check_97badc8bd6e7_51 : Rule := ⟨.may, none, some "重点区域外设区的市级人民政府", .basis "根据大气污染防治需要", "决定在其行政区域内执行重点区域大气污染防治措施"⟩
theorem rule_97badc8bd6e7_51 (e : Evidence) :
    review check_97badc8bd6e7_51 e = .allowed ↔ established check_97badc8bd6e7_51 e :=
  established_iff check_97badc8bd6e7_51 e
example : tests check_97badc8bd6e7_51 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《黑龙江省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf0c1d00b1d46
原文节选
第二十一条（节选）　宗教教职人员有权按照所在地有关规定，享受基本公共服务。
行使条件与依据
-/
def check_38e54e2cbd06_21 : Rule := ⟨.right, none, some "宗教教职人员", .basis "按照所在地有关规定", "享受基本公共服务"⟩
theorem rule_38e54e2cbd06_21 (e : Evidence) :
    review check_38e54e2cbd06_21 e = .entitled ↔ established check_38e54e2cbd06_21 e :=
  established_iff check_38e54e2cbd06_21 e
example : tests check_38e54e2cbd06_21 =
    [.entitled, .outside, .outside, .entitled, .outside, .entitled, .pending, .pending, .outside] := by rfl

/- 《黑龙江省实施《中华人民共和国人民防空法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed001d6472b41
原文节选
第十九条（节选）　各级人民防空主管部门可以按有关规定利用人民防空通信设施为社会服务，并接受通信主管部门的行业管理。
许可条件与完整事项
-/
def check_93bd5f27463b_19 : Rule := ⟨.may, none, some "各级人民防空主管部门", .none, "按有关规定利用人民防空通信设施为社会服务，并接受通信主管部门的行业管理"⟩
theorem rule_93bd5f27463b_19 (e : Evidence) :
    review check_93bd5f27463b_19 e = .allowed ↔ established check_93bd5f27463b_19 e :=
  established_iff check_93bd5f27463b_19 e
example : tests check_93bd5f27463b_19 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《黑龙江省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df521bc81acf
原文节选
第十七条（节选）　主任会议可以决定将报告交有关专门委员会审议。
许可条件与完整事项
-/
def check_4c1bc09cc0a7_17 : Rule := ⟨.may, none, some "主任会议", .none, "决定将报告交有关专门委员会审议"⟩
theorem rule_4c1bc09cc0a7_17 (e : Evidence) :
    review check_4c1bc09cc0a7_17 e = .allowed ↔ established check_4c1bc09cc0a7_17 e :=
  established_iff check_4c1bc09cc0a7_17 e
example : tests check_4c1bc09cc0a7_17 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《黑龙江省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df521bc81acf
原文节选
第三十二条（节选）　常务委员会可以在适当时候，听取和审议本级接受上级财政税收返还和转移支付有关情况的报告。
许可条件与完整事项
-/
def check_4c1bc09cc0a7_32 : Rule := ⟨.may, none, some "常务委员会", .none, "在适当时候，听取和审议本级接受上级财政税收返还和转移支付有关情况的报告"⟩
theorem rule_4c1bc09cc0a7_32 (e : Evidence) :
    review check_4c1bc09cc0a7_32 e = .allowed ↔ established check_4c1bc09cc0a7_32 e :=
  established_iff check_4c1bc09cc0a7_32 e
example : tests check_4c1bc09cc0a7_32 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《黑龙江省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df521bc81acf
原文节选
第四十五条（节选）　上级人民代表大会常务委员会根据需要，可以与下级人民代表大会常务委员会联动开展执法检查。
许可条件与完整事项
-/
def check_4c1bc09cc0a7_45 : Rule := ⟨.may, some "上级人民代表大会常务委员会根据需要", none, .none, "与下级人民代表大会常务委员会联动开展执法检查"⟩
theorem rule_4c1bc09cc0a7_45 (e : Evidence) :
    review check_4c1bc09cc0a7_45 e = .allowed ↔ established check_4c1bc09cc0a7_45 e :=
  established_iff check_4c1bc09cc0a7_45 e
example : tests check_4c1bc09cc0a7_45 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《黑龙江省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df521bc81acf
原文节选
第五十六条（节选）　在专门委员会会议上答复的，提质询案的常务委员会组成人员有权列席会议，发表意见。
行使条件与完整事项
-/
def check_4c1bc09cc0a7_56 : Rule := ⟨.right, some "在专门委员会会议上答复的", some "提质询案的常务委员会组成人员", .none, "列席会议，发表意见"⟩
theorem rule_4c1bc09cc0a7_56 (e : Evidence) :
    review check_4c1bc09cc0a7_56 e = .entitled ↔ established check_4c1bc09cc0a7_56 e :=
  established_iff check_4c1bc09cc0a7_56 e
example : tests check_4c1bc09cc0a7_56 =
    [.entitled, .outside, .outside, .outside, .entitled, .entitled, .pending, .pending, .outside] := by rfl

/- 《黑龙江省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df521bc81acf
原文节选
第五十九条（节选）　主任会议可以向常务委员会提议组织关于特定问题的调查委员会，提请常务委员会审议。
许可条件与完整事项
-/
def check_4c1bc09cc0a7_59 : Rule := ⟨.may, none, some "主任会议", .none, "向常务委员会提议组织关于特定问题的调查委员会，提请常务委员会审议"⟩
theorem rule_4c1bc09cc0a7_59 (e : Evidence) :
    review check_4c1bc09cc0a7_59 e = .allowed ↔ established check_4c1bc09cc0a7_59 e :=
  established_iff check_4c1bc09cc0a7_59 e
example : tests check_4c1bc09cc0a7_59 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《黑龙江省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df521bc81acf
原文节选
第六十二条（节选）　调查委员会可以根据需要，提请主任会议同意后，要求有关国家机关参与调查工作。
许可条件与完整事项
-/
def check_4c1bc09cc0a7_62 : Rule := ⟨.may, none, some "调查委员会", .none, "根据需要，提请主任会议同意后，要求有关国家机关参与调查工作"⟩
theorem rule_4c1bc09cc0a7_62 (e : Evidence) :
    review check_4c1bc09cc0a7_62 e = .allowed ↔ established check_4c1bc09cc0a7_62 e :=
  established_iff check_4c1bc09cc0a7_62 e
example : tests check_4c1bc09cc0a7_62 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《黑龙江省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df521bc81acf
原文节选
第六十六条（节选）　主任会议可以向常务委员会提出对本办法第六十五条所列国家机关工作人员的撤职案。
许可条件与完整事项
-/
def check_4c1bc09cc0a7_66 : Rule := ⟨.may, none, some "主任会议", .none, "向常务委员会提出对本办法第六十五条所列国家机关工作人员的撤职案"⟩
theorem rule_4c1bc09cc0a7_66 (e : Evidence) :
    review check_4c1bc09cc0a7_66 e = .allowed ↔ established check_4c1bc09cc0a7_66 e :=
  established_iff check_4c1bc09cc0a7_66 e
example : tests check_4c1bc09cc0a7_66 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《黑龙江省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ca5467c1a
原文节选
第十七条（节选）　归侨、侨眷因私出境时，可以按照外汇管理部门的有关规定，兑换一定数额的外汇。
许可条件与依据
-/
def check_4a7fc570db0b_17 : Rule := ⟨.may, some "归侨、侨眷因私出境时", none, .basis "按照外汇管理部门的有关规定", "兑换一定数额的外汇"⟩
theorem rule_4a7fc570db0b_17 (e : Evidence) :
    review check_4a7fc570db0b_17 e = .allowed ↔ established check_4a7fc570db0b_17 e :=
  established_iff check_4a7fc570db0b_17 e
example : tests check_4a7fc570db0b_17 =
    [.allowed, .outside, .outside, .outside, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《黑龙江省实施《中华人民共和国水法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02de5517006
原文节选
第四十一条（节选）　因突发事件、干旱等情况造成居民用水短缺的，县以上人民政府可以根据当地水资源供需状况，启动用水应急预案，报上一级人民政府批准后实施。
许可条件与依据
-/
def check_abb45b412ec9_41 : Rule := ⟨.may, some "因突发事件、干旱等情况造成居民用水短缺的", some "县以上人民政府", .basis "根据当地水资源供需状况", "启动用水应急预案，报上一级人民政府批准后实施"⟩
theorem rule_abb45b412ec9_41 (e : Evidence) :
    review check_abb45b412ec9_41 e = .allowed ↔ established check_abb45b412ec9_41 e :=
  established_iff check_abb45b412ec9_41 e
example : tests check_abb45b412ec9_41 =
    [.allowed, .outside, .outside, .outside, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《黑龙江省实施《中华人民共和国种子法》条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168272a61800145
原文节选
第十二条（节选）　县级以上人民政府可以根据本地实际，建立农作物种子、林木种子生产基地，推进种子生产基地规模化、机械化、标准化、集约化、信息化建设。
许可条件与依据
-/
def check_9c206fe880b5_12 : Rule := ⟨.may, none, some "县级以上人民政府", .basis "根据本地实际", "建立农作物种子、林木种子生产基地，推进种子生产基地规模化、机械化、标准化、集约化、信息化建设"⟩
theorem rule_9c206fe880b5_12 (e : Evidence) :
    review check_9c206fe880b5_12 e = .allowed ↔ established check_9c206fe880b5_12 e :=
  established_iff check_9c206fe880b5_12 e
example : tests check_9c206fe880b5_12 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《黑龙江省实施《中华人民共和国防洪法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed42e3bdb3b6d
原文节选
第二十五条（节选）　非常情况下，省人民政府防汛指挥机构可以宣布提前或延长防汛期。
许可条件与完整事项
-/
def check_d2e42380659c_25 : Rule := ⟨.may, some "非常情况下", some "省人民政府防汛指挥机构", .none, "宣布提前或延长防汛期"⟩
theorem rule_d2e42380659c_25 (e : Evidence) :
    review check_d2e42380659c_25 e = .allowed ↔ established check_d2e42380659c_25 e :=
  established_iff check_d2e42380659c_25 e
example : tests check_d2e42380659c_25 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《黑龙江省工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467958af20449
原文节选
第二十二条（节选）　县级以上地方总工会可以通过建立法律服务组织等方式，在同级司法行政部门的指导下，依法为所属工会和职工提供法律援助等法律服务。
许可条件与方式
-/
def check_d15cef4cd80c_22 : Rule := ⟨.may, none, some "县级以上地方总工会", .method "通过建立法律服务组织等方式", "在同级司法行政部门的指导下，依法为所属工会和职工提供法律援助等法律服务"⟩
theorem rule_d15cef4cd80c_22 (e : Evidence) :
    review check_d15cef4cd80c_22 e = .allowed ↔ established check_d15cef4cd80c_22 e :=
  established_iff check_d15cef4cd80c_22 e
example : tests check_d15cef4cd80c_22 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467958af20449
原文节选
第二十三条（节选）　工会可以通过建设服务站点、购买社会服务、开展志愿服务活动等方式，为职工提供普惠性服务。
许可条件与方式
-/
def check_d15cef4cd80c_23 : Rule := ⟨.may, none, some "工会", .method "通过建设服务站点、购买社会服务、开展志愿服务活动等方式", "为职工提供普惠性服务"⟩
theorem rule_d15cef4cd80c_23 (e : Evidence) :
    review check_d15cef4cd80c_23 e = .allowed ↔ established check_d15cef4cd80c_23 e :=
  established_iff check_d15cef4cd80c_23 e
example : tests check_d15cef4cd80c_23 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467958af20449
原文节选
第二十六条（节选）　拒不执行支付令的，工会可以依法申请人民法院强制执行。
许可条件与完整事项
-/
def check_d15cef4cd80c_26 : Rule := ⟨.may, some "拒不执行支付令的", some "工会", .none, "依法申请人民法院强制执行"⟩
theorem rule_d15cef4cd80c_26 (e : Evidence) :
    review check_d15cef4cd80c_26 e = .allowed ↔ established check_d15cef4cd80c_26 e :=
  established_iff check_d15cef4cd80c_26 e
example : tests check_d15cef4cd80c_26 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《黑龙江省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85a3999436e6
原文节选
第三十七条（节选）　各级人民政府及其有关部门可以依法通过购买服务等方式，支持志愿服务运营管理，并依照国家有关规定向社会公开购买服务的项目目录、服务标准、资金预算等相关情况。
许可条件与完整事项
-/
def check_73d48fc7b4ed_37 : Rule := ⟨.may, none, some "各级人民政府及其有关部门", .none, "依法通过购买服务等方式，支持志愿服务运营管理，并依照国家有关规定向社会公开购买服务的项目目录、服务标准、资金预算等相关情况"⟩
theorem rule_73d48fc7b4ed_37 (e : Evidence) :
    review check_73d48fc7b4ed_37 e = .allowed ↔ established check_73d48fc7b4ed_37 e :=
  established_iff check_73d48fc7b4ed_37 e
example : tests check_73d48fc7b4ed_37 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《黑龙江省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85a3999436e6
原文节选
第五十七条（节选）　志愿服务组织以外的其他组织可以依法开展力所能及的志愿服务活动。
许可条件与完整事项
-/
def check_73d48fc7b4ed_57 : Rule := ⟨.may, none, some "志愿服务组织以外的其他组织", .none, "依法开展力所能及的志愿服务活动"⟩
theorem rule_73d48fc7b4ed_57 (e : Evidence) :
    review check_73d48fc7b4ed_57 e = .allowed ↔ established check_73d48fc7b4ed_57 e :=
  established_iff check_73d48fc7b4ed_57 e
example : tests check_73d48fc7b4ed_57 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《黑龙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839912f7907
原文节选
第七条（节选）　公民和社会组织有权向国家机关反映未成年人的合理诉求，对未成年人的保护工作实行社会监督。
行使条件与完整事项
-/
def check_8e306630cda0_7 : Rule := ⟨.right, none, some "公民和社会组织", .none, "向国家机关反映未成年人的合理诉求，对未成年人的保护工作实行社会监督"⟩
theorem rule_8e306630cda0_7 (e : Evidence) :
    review check_8e306630cda0_7 e = .entitled ↔ established check_8e306630cda0_7 e :=
  established_iff check_8e306630cda0_7 e
example : tests check_8e306630cda0_7 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《黑龙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101936690aca146e1
原文节选
第三十二条（节选）　机关、团体、企业事业单位和其他组织以及公民根据经济建设、国防建设、教学科研和其他工作的需要，可以按照国家有关规定，利用国家档案馆未开放的档案以及有关机关、团体、企业事业单位和其他组织保存的档案。
许可条件与依据
-/
def check_ed81c7c294a7_32 : Rule := ⟨.may, some "机关、团体、企业事业单位和其他组织以及公民根据经济建设、国防建设、教学科研和其他工作的需要", none, .basis "按照国家有关规定", "利用国家档案馆未开放的档案以及有关机关、团体、企业事业单位和其他组织保存的档案"⟩
theorem rule_ed81c7c294a7_32 (e : Evidence) :
    review check_ed81c7c294a7_32 e = .allowed ↔ established check_ed81c7c294a7_32 e :=
  established_iff check_ed81c7c294a7_32 e
example : tests check_ed81c7c294a7_32 =
    [.allowed, .outside, .outside, .outside, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《黑龙江省森林植物园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cac796435ce
原文节选
第十五条（节选）　植物园管理机构可以根据当年物候情况延长森林防火期，并予以公告。
许可条件与完整事项
-/
def check_8ee4c4ac4371_15 : Rule := ⟨.may, none, some "植物园管理机构", .none, "根据当年物候情况延长森林防火期，并予以公告"⟩
theorem rule_8ee4c4ac4371_15 (e : Evidence) :
    review check_8ee4c4ac4371_15 e = .allowed ↔ established check_8ee4c4ac4371_15 e :=
  established_iff check_8ee4c4ac4371_15 e
example : tests check_8ee4c4ac4371_15 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《黑龙江省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb7c992b1e
原文节选
第五条（节选）　县（市、区）人民政府可以采取购买公益性岗位等方式为乡镇、街道、社区居民委员会配备残疾人专职委员，做好残疾人服务工作。
许可条件与完整事项
-/
def check_0c10d98d54c1_5 : Rule := ⟨.may, none, some "县（市、区）人民政府", .none, "采取购买公益性岗位等方式为乡镇、街道、社区居民委员会配备残疾人专职委员，做好残疾人服务工作"⟩
theorem rule_0c10d98d54c1_5 (e : Evidence) :
    review check_0c10d98d54c1_5 e = .allowed ↔ established check_0c10d98d54c1_5 e :=
  established_iff check_0c10d98d54c1_5 e
example : tests check_0c10d98d54c1_5 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《黑龙江省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb7c992b1e
原文节选
第二十条（节选）　县级以上人民政府可以根据实际情况建设残疾人康复教育学校，接收不适宜在普通教育机构就读的残疾儿童、少年，实施康复、养护和教育。
许可条件与完整事项
-/
def check_0c10d98d54c1_20 : Rule := ⟨.may, none, some "县级以上人民政府", .none, "根据实际情况建设残疾人康复教育学校，接收不适宜在普通教育机构就读的残疾儿童、少年，实施康复、养护和教育"⟩
theorem rule_0c10d98d54c1_20 (e : Evidence) :
    review check_0c10d98d54c1_20 e = .allowed ↔ established check_0c10d98d54c1_20 e :=
  established_iff check_0c10d98d54c1_20 e
example : tests check_0c10d98d54c1_20 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《黑龙江省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb7c992b1e
原文节选
第四十八条（节选）　电信、互联网等运营企业可以根据残疾人的特点和需求，推出适合残疾人使用的信息产品和符合残疾人需要的业务服务。
许可条件与依据
-/
def check_0c10d98d54c1_48 : Rule := ⟨.may, none, some "电信、互联网等运营企业", .basis "根据残疾人的特点和需求", "推出适合残疾人使用的信息产品和符合残疾人需要的业务服务"⟩
theorem rule_0c10d98d54c1_48 (e : Evidence) :
    review check_0c10d98d54c1_48 e = .allowed ↔ established check_0c10d98d54c1_48 e :=
  established_iff check_0c10d98d54c1_48 e
example : tests check_0c10d98d54c1_48 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《黑龙江省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d859a22587725
原文节选
第十一条（节选）　工会、共产主义青年团、妇女联合会、残疾人联合会等群团组织可以结合自身职责和工作实际，向职工、未成年人、妇女、残疾人等特定群体提供与其特点和需求相适应的法律援助服务。
许可条件与依据
-/
def check_f3f7af0b30d0_11 : Rule := ⟨.may, none, some "工会、共产主义青年团、妇女联合会、残疾人联合会等群团组织", .basis "结合自身职责和工作实际", "向职工、未成年人、妇女、残疾人等特定群体提供与其特点和需求相适应的法律援助服务"⟩
theorem rule_f3f7af0b30d0_11 (e : Evidence) :
    review check_f3f7af0b30d0_11 e = .allowed ↔ established check_f3f7af0b30d0_11 e :=
  established_iff check_f3f7af0b30d0_11 e
example : tests check_f3f7af0b30d0_11 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《黑龙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a31fbebe031b
原文节选
第四十七条（节选）　县级以上人民政府消防救援机构有权根据需要封闭火灾现场，负责调查火灾原因，统计火灾损失。
行使条件与完整事项
-/
def check_b3b514684164_47 : Rule := ⟨.right, none, some "县级以上人民政府消防救援机构", .none, "根据需要封闭火灾现场，负责调查火灾原因，统计火灾损失"⟩
theorem rule_b3b514684164_47 (e : Evidence) :
    review check_b3b514684164_47 e = .entitled ↔ established check_b3b514684164_47 e :=
  established_iff check_b3b514684164_47 e
example : tests check_b3b514684164_47 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《黑龙江省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4d260c94293
原文节选
第四条（节选）　县级以上人民政府可以根据工作需要，建立由有关部门和电力企业参加的电力设施建设与保护工作领导小组，组织、协调本行政区域内电力设施建设与保护工作。
许可条件与依据
-/
def check_6609f2a8cf6b_4 : Rule := ⟨.may, none, some "县级以上人民政府", .basis "根据工作需要", "建立由有关部门和电力企业参加的电力设施建设与保护工作领导小组，组织、协调本行政区域内电力设施建设与保护工作"⟩
theorem rule_6609f2a8cf6b_4 (e : Evidence) :
    review check_6609f2a8cf6b_4 e = .allowed ↔ established check_6609f2a8cf6b_4 e :=
  established_iff check_6609f2a8cf6b_4 e
example : tests check_6609f2a8cf6b_4 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《黑龙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0540767780a
原文节选
第五十四条（节选）　情节严重的，可以责令停产整顿，直至吊销采矿许可证。
许可条件与完整事项
-/
def check_0ec45ceee83f_54 : Rule := ⟨.may, some "情节严重的", none, .none, "责令停产整顿，直至吊销采矿许可证"⟩
theorem rule_0ec45ceee83f_54 (e : Evidence) :
    review check_0ec45ceee83f_54 e = .allowed ↔ established check_0ec45ceee83f_54 e :=
  established_iff check_0ec45ceee83f_54 e
example : tests check_0ec45ceee83f_54 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《黑龙江省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f3ca6d312754
原文节选
第四十七条（节选）　省级行业行政主管部门可以根据有关规定建立行业信用评价机制，并指导下级行业行政主管部门开展行业信用评价。
许可条件与完整事项
-/
def check_2d20dc786b57_47 : Rule := ⟨.may, none, some "省级行业行政主管部门", .none, "根据有关规定建立行业信用评价机制，并指导下级行业行政主管部门开展行业信用评价"⟩
theorem rule_2d20dc786b57_47 (e : Evidence) :
    review check_2d20dc786b57_47 e = .allowed ↔ established check_2d20dc786b57_47 e :=
  established_iff check_2d20dc786b57_47 e
example : tests check_2d20dc786b57_47 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《黑龙江省社会矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6107709f
原文节选
第十八条（节选）　行业协会、商会等社会组织可以设立行业性、专业性调解组织，调解具有行业性、专业性以及特定类型的民事、商事纠纷。
许可条件与完整事项
-/
def check_982cf178c284_18 : Rule := ⟨.may, none, some "行业协会、商会等社会组织", .none, "设立行业性、专业性调解组织，调解具有行业性、专业性以及特定类型的民事、商事纠纷"⟩
theorem rule_982cf178c284_18 (e : Evidence) :
    review check_982cf178c284_18 e = .allowed ↔ established check_982cf178c284_18 e :=
  established_iff check_982cf178c284_18 e
example : tests check_982cf178c284_18 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《黑龙江省社会矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6107709f
原文节选
第三十二条（节选）　行政机关和法律、法规授权的具有管理社会公共事务职能的组织在其法定职权范围内，可以通过建议、辅导、规劝等方式，引导当事人通过和解、调解化解纠纷。
许可条件与方式
-/
def check_982cf178c284_32 : Rule := ⟨.may, some "行政机关和法律、法规授权的具有管理社会公共事务职能的组织在其法定职权范围内", none, .method "通过建议、辅导、规劝等方式", "引导当事人通过和解、调解化解纠纷"⟩
theorem rule_982cf178c284_32 (e : Evidence) :
    review check_982cf178c284_32 e = .allowed ↔ established check_982cf178c284_32 e :=
  established_iff check_982cf178c284_32 e
example : tests check_982cf178c284_32 =
    [.allowed, .outside, .outside, .outside, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省社会矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6107709f
原文节选
第五十三条（节选）　调解组织可以依托网络信息化平台，通过在线咨询、调解等方式，面向社会提供专业调解服务。
许可条件与完整事项
-/
def check_982cf178c284_53 : Rule := ⟨.may, none, some "调解组织", .none, "依托网络信息化平台，通过在线咨询、调解等方式，面向社会提供专业调解服务"⟩
theorem rule_982cf178c284_53 (e : Evidence) :
    review check_982cf178c284_53 e = .allowed ↔ established check_982cf178c284_53 e :=
  established_iff check_982cf178c284_53 e
example : tests check_982cf178c284_53 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《黑龙江省社会矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6107709f
原文节选
第五十六条（节选）　各级人民政府、人民政府所属部门、人民法院、人民检察院和有条件的人民团体可以通过购买服务的方式，支持有关调解组织开展社会矛盾纠纷多元化解工作。
许可条件与方式
-/
def check_982cf178c284_56 : Rule := ⟨.may, none, some "各级人民政府、人民政府所属部门、人民法院、人民检察院和有条件的人民团体", .method "通过购买服务的方式", "支持有关调解组织开展社会矛盾纠纷多元化解工作"⟩
theorem rule_982cf178c284_56 (e : Evidence) :
    review check_982cf178c284_56 e = .allowed ↔ established check_982cf178c284_56 e :=
  established_iff check_982cf178c284_56 e
example : tests check_982cf178c284_56 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd67b41c2f
原文节选
第二十六条（节选）　有条件的企业可以创办行业博物馆、科技馆，建立科普组织，开展科普活动。
许可条件与完整事项
-/
def check_5fb3084b58f7_26 : Rule := ⟨.may, none, some "有条件的企业", .none, "创办行业博物馆、科技馆，建立科普组织，开展科普活动"⟩
theorem rule_5fb3084b58f7_26 (e : Evidence) :
    review check_5fb3084b58f7_26 e = .allowed ↔ established check_5fb3084b58f7_26 e :=
  established_iff check_5fb3084b58f7_26 e
example : tests check_5fb3084b58f7_26 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《黑龙江省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02de42d2ef2
原文节选
第四十三条（节选）　科学技术研究开发机构、高等学校、企业可以根据实际需要，按照有关规定正式聘任境外科学技术人员在本省从事科学技术工作，并给予相应的待遇。
许可条件与依据
-/
def check_93e5f2919bfa_43 : Rule := ⟨.may, none, some "科学技术研究开发机构、高等学校、企业", .basis "根据实际需要", "按照有关规定正式聘任境外科学技术人员在本省从事科学技术工作，并给予相应的待遇"⟩
theorem rule_93e5f2919bfa_43 (e : Evidence) :
    review check_93e5f2919bfa_43 e = .allowed ↔ established check_93e5f2919bfa_43 e :=
  established_iff check_93e5f2919bfa_43 e
example : tests check_93e5f2919bfa_43 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《黑龙江省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282970c66c47
原文节选
第二十七条（节选）　市、县级人民政府可以提高津贴标准，扩大发放范围，对一百周岁以上老年人予以特殊照顾。
许可条件与完整事项
-/
def check_73a0691bbe17_27 : Rule := ⟨.may, none, some "市、县级人民政府", .none, "提高津贴标准，扩大发放范围，对一百周岁以上老年人予以特殊照顾"⟩
theorem rule_73a0691bbe17_27 (e : Evidence) :
    review check_73a0691bbe17_27 e = .allowed ↔ established check_73a0691bbe17_27 e :=
  established_iff check_73a0691bbe17_27 e
example : tests check_73a0691bbe17_27 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《黑龙江省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282970c66c47
原文节选
第三十八条（节选）　县级以上人民政府可以通过补贴保险费等方式引导养老机构参加责任保险，并推动老年人意外伤害保险和长期护理保险工作。
许可条件与完整事项
-/
def check_73a0691bbe17_38 : Rule := ⟨.may, none, some "县级以上人民政府", .none, "通过补贴保险费等方式引导养老机构参加责任保险，并推动老年人意外伤害保险和长期护理保险工作"⟩
theorem rule_73a0691bbe17_38 (e : Evidence) :
    review check_73a0691bbe17_38 e = .allowed ↔ established check_73a0691bbe17_38 e :=
  established_iff check_73a0691bbe17_38 e
example : tests check_73a0691bbe17_38 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《黑龙江省节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e9995339472b
原文节选
第三十五条（节选）　县级以上人民政府可以根据实际情况，建立与节约用水成效、农业水价水平、财政事权和支出责任、财力状况相适应的农业用水精准补贴机制。
许可条件与依据
-/
def check_98188cfec13d_35 : Rule := ⟨.may, none, some "县级以上人民政府", .basis "根据实际情况", "建立与节约用水成效、农业水价水平、财政事权和支出责任、财力状况相适应的农业用水精准补贴机制"⟩
theorem rule_98188cfec13d_35 (e : Evidence) :
    review check_98188cfec13d_35 e = .allowed ↔ established check_98188cfec13d_35 e :=
  established_iff check_98188cfec13d_35 e
example : tests check_98188cfec13d_35 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《黑龙江省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c114bd41e0
原文节选
第六十一条（节选）　县（市）人民政府可以根据本行政区域实际情况安排节能专项资金，用于支持节能工作。
许可条件与完整事项
-/
def check_bfb2189f743e_61 : Rule := ⟨.may, none, some "县（市）人民政府", .none, "根据本行政区域实际情况安排节能专项资金，用于支持节能工作"⟩
theorem rule_bfb2189f743e_61 (e : Evidence) :
    review check_bfb2189f743e_61 e = .allowed ↔ established check_bfb2189f743e_61 e :=
  established_iff check_bfb2189f743e_61 e
example : tests check_bfb2189f743e_61 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《黑龙江省规范行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb636e2b00
原文节选
第二十四条（节选）　行政许可平台管理机构可以整合行政许可申请人办理相关行政许可需要重复填写的申请信息，推进申请信息共享。
许可条件与完整事项
-/
def check_5c0b07f7e66c_24 : Rule := ⟨.may, none, some "行政许可平台管理机构", .none, "整合行政许可申请人办理相关行政许可需要重复填写的申请信息，推进申请信息共享"⟩
theorem rule_5c0b07f7e66c_24 (e : Evidence) :
    review check_5c0b07f7e66c_24 e = .allowed ↔ established check_5c0b07f7e66c_24 e :=
  established_iff check_5c0b07f7e66c_24 e
example : tests check_5c0b07f7e66c_24 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《黑龙江省调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf082fa6b1a1a
原文节选
第二十一条（节选）　律师协会可以设立律师调解组织，鼓励律师事务所设立律师调解组织，组织律师参与调解工作，化解矛盾纠纷。
许可条件与完整事项
-/
def check_018ffe94b876_21 : Rule := ⟨.may, none, some "律师协会", .none, "设立律师调解组织，鼓励律师事务所设立律师调解组织，组织律师参与调解工作，化解矛盾纠纷"⟩
theorem rule_018ffe94b876_21 (e : Evidence) :
    review check_018ffe94b876_21 e = .allowed ↔ established check_018ffe94b876_21 e :=
  established_iff check_018ffe94b876_21 e
example : tests check_018ffe94b876_21 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《黑龙江省调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf082fa6b1a1a
原文节选
第二十九条（节选）　乡（镇）人民政府可以设立农村土地承包经营纠纷调解委员会，对农村土地承包经营纠纷进行调解。
许可条件与完整事项
-/
def check_018ffe94b876_29 : Rule := ⟨.may, none, some "乡（镇）人民政府", .none, "设立农村土地承包经营纠纷调解委员会，对农村土地承包经营纠纷进行调解"⟩
theorem rule_018ffe94b876_29 (e : Evidence) :
    review check_018ffe94b876_29 e = .allowed ↔ established check_018ffe94b876_29 e :=
  established_iff check_018ffe94b876_29 e
example : tests check_018ffe94b876_29 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《黑龙江省边境经济合作区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d851121748
原文节选
第二十六条（节选）　管委会有权按照规定任免、聘用和奖惩管委会的工作人员。
行使条件与完整事项
-/
def check_dbb87c3a9025_26 : Rule := ⟨.right, none, some "管委会", .none, "按照规定任免、聘用和奖惩管委会的工作人员"⟩
theorem rule_dbb87c3a9025_26 (e : Evidence) :
    review check_dbb87c3a9025_26 e = .entitled ↔ established check_dbb87c3a9025_26 e :=
  established_iff check_dbb87c3a9025_26 e
example : tests check_dbb87c3a9025_26 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《黑龙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737a4bd2ca0b12
原文节选
第八条（节选）　申请人不足三个的，招标人可以重新组织招标，重新招标申请人仍不足三个的，按照实施行政许可管理，根据受理行政许可申请的先后顺序作出准予行政许可的决定。
许可条件与完整事项
-/
def check_12453068b92d_8 : Rule := ⟨.may, some "申请人不足三个的", some "招标人", .none, "重新组织招标，重新招标申请人仍不足三个的，按照实施行政许可管理，根据受理行政许可申请的先后顺序作出准予行政许可的决定"⟩
theorem rule_12453068b92d_8 (e : Evidence) :
    review check_12453068b92d_8 e = .allowed ↔ established check_12453068b92d_8 e :=
  established_iff check_12453068b92d_8 e
example : tests check_12453068b92d_8 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《黑龙江省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be2ecdad33205
原文节选
第二十四条（节选）　邮政企业可以根据用户的要求，与用户签订延伸投递服务协议，约定延伸投递服务的位置和方式。
许可条件与依据
-/
def check_1189bf0ba1b8_24 : Rule := ⟨.may, none, some "邮政企业", .basis "根据用户的要求", "与用户签订延伸投递服务协议，约定延伸投递服务的位置和方式"⟩
theorem rule_1189bf0ba1b8_24 (e : Evidence) :
    review check_1189bf0ba1b8_24 e = .allowed ↔ established check_1189bf0ba1b8_24 e :=
  established_iff check_1189bf0ba1b8_24 e
example : tests check_1189bf0ba1b8_24 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《黑龙江省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be2ecdad33205
原文节选
第四十六条（节选）　邮政管理机构根据履行监督管理职责需要，可以要求邮政企业、快递企业报告有关经营情况。
许可条件与完整事项
-/
def check_1189bf0ba1b8_46 : Rule := ⟨.may, some "邮政管理机构根据履行监督管理职责需要", none, .none, "要求邮政企业、快递企业报告有关经营情况"⟩
theorem rule_1189bf0ba1b8_46 (e : Evidence) :
    review check_1189bf0ba1b8_46 e = .allowed ↔ established check_1189bf0ba1b8_46 e :=
  established_iff check_1189bf0ba1b8_46 e
example : tests check_1189bf0ba1b8_46 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《黑龙江省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806dc9e4899
原文节选
第十三条（节选）　县级以上人民政府文化主管部门可以建立非物质文化遗产专家库，专家库由历史、文学、艺术、民族、民俗、体育、医药等相关领域具有良好职业道德和较高学术水平的专家组成。
许可条件与完整事项
-/
def check_6ca64c738f2d_13 : Rule := ⟨.may, none, some "县级以上人民政府文化主管部门", .none, "建立非物质文化遗产专家库，专家库由历史、文学、艺术、民族、民俗、体育、医药等相关领域具有良好职业道德和较高学术水平的专家组成"⟩
theorem rule_6ca64c738f2d_13 (e : Evidence) :
    review check_6ca64c738f2d_13 e = .allowed ↔ established check_6ca64c738f2d_13 e :=
  established_iff check_6ca64c738f2d_13 e
example : tests check_6ca64c738f2d_13 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《黑龙江省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be2e97e813099
原文节选
第三十一条（节选）　县级以上人民代表大会常务委员会可以采取听取和审议政府专项工作报告、执法检查、视察、专题调研、询问、质询、特定问题调查等方式，对本级和下级预算执行情况进行监督。
许可条件与方式
-/
def check_8cc466d56f62_31 : Rule := ⟨.may, none, some "县级以上人民代表大会常务委员会", .method "采取听取和审议政府专项工作报告、执法检查、视察、专题调研、询问、质询、特定问题调查等方式", "对本级和下级预算执行情况进行监督"⟩
theorem rule_8cc466d56f62_31 (e : Evidence) :
    review check_8cc466d56f62_31 e = .allowed ↔ established check_8cc466d56f62_31 e :=
  established_iff check_8cc466d56f62_31 e
example : tests check_8cc466d56f62_31 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
