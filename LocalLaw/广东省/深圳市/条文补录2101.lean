import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《深圳市义工服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e631332551
原文节选
第二十五条（节选）　义工服务组织可以与服务对象签订服务协议，明确双方的权利和义务以及解决争议的方法。
许可条件与完整事项
-/
def check_859ead5dff3e_25 : Rule := ⟨.may, none, some "义工服务组织", .none, "与服务对象签订服务协议，明确双方的权利和义务以及解决争议的方法"⟩
theorem rule_859ead5dff3e_25 (e : Evidence) :
    review check_859ead5dff3e_25 e = .allowed ↔ established check_859ead5dff3e_25 e :=
  established_iff check_859ead5dff3e_25 e
example : tests check_859ead5dff3e_25 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《深圳市停车场规划建设和机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e88ed5ab86455
原文节选
第五条（节选）　市人民政府可以根据本市机动车增长和停车场发展的情况，制定机动车停放服务发展的有关政策。
许可条件与依据
-/
def check_e77d893e5646_5 : Rule := ⟨.may, none, some "市人民政府", .basis "根据本市机动车增长和停车场发展的情况", "制定机动车停放服务发展的有关政策"⟩
theorem rule_e77d893e5646_5 (e : Evidence) :
    review check_e77d893e5646_5 e = .allowed ↔ established check_e77d893e5646_5 e :=
  established_iff check_e77d893e5646_5 e
example : tests check_e77d893e5646_5 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《深圳市公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef65662f37
原文节选
第四十八条（节选）　市政府可以根据公用事业不同行业的特点设立价格调节准备金，专项用于公用事业价格和利润的调控。
许可条件与完整事项
-/
def check_0549520b35d8_48 : Rule := ⟨.may, none, some "市政府", .none, "根据公用事业不同行业的特点设立价格调节准备金，专项用于公用事业价格和利润的调控"⟩
theorem rule_0549520b35d8_48 (e : Evidence) :
    review check_0549520b35d8_48 e = .allowed ↔ established check_0549520b35d8_48 e :=
  established_iff check_0549520b35d8_48 e
example : tests check_0549520b35d8_48 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《深圳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167bb056d642661
原文节选
第五条（节选）　社区居民委员会、住宅区业主委员会可以召集居民会议、业主大会就养犬的有关事项依法制订公约，并监督实施。
许可条件与完整事项
-/
def check_34e6d804f432_5 : Rule := ⟨.may, none, some "社区居民委员会、住宅区业主委员会", .none, "召集居民会议、业主大会就养犬的有关事项依法制订公约，并监督实施"⟩
theorem rule_34e6d804f432_5 (e : Evidence) :
    review check_34e6d804f432_5 e = .allowed ↔ established check_34e6d804f432_5 e :=
  established_iff check_34e6d804f432_5 e
example : tests check_34e6d804f432_5 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《深圳市实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e953f077a32a2
原文节选
第二十七条（节选）　市、区人民防空工程质量监管部门可以依法委托建设工程质量监督机构，对人民防空工程建设的施工过程进行质量监督。
许可条件与完整事项
-/
def check_e0607738a13c_27 : Rule := ⟨.may, none, some "市、区人民防空工程质量监管部门", .none, "依法委托建设工程质量监督机构，对人民防空工程建设的施工过程进行质量监督"⟩
theorem rule_e0607738a13c_27 (e : Evidence) :
    review check_e0607738a13c_27 e = .allowed ↔ established check_e0607738a13c_27 e :=
  established_iff check_e0607738a13c_27 e
example : tests check_e0607738a13c_27 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《深圳市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7b47f16ad
原文节选
第十一条（节选）　价格鉴证机构从事业务时，可以向委托机关查阅进行价格鉴证所需要的文件和资料，进行现场勘察，要求委托机关提供必要的协助。
许可条件与完整事项
-/
def check_ea2de79a9e9e_11 : Rule := ⟨.may, some "价格鉴证机构从事业务时", none, .none, "向委托机关查阅进行价格鉴证所需要的文件和资料，进行现场勘察，要求委托机关提供必要的协助"⟩
theorem rule_ea2de79a9e9e_11 (e : Evidence) :
    review check_ea2de79a9e9e_11 e = .allowed ↔ established check_ea2de79a9e9e_11 e :=
  established_iff check_ea2de79a9e9e_11 e
example : tests check_ea2de79a9e9e_11 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《深圳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017405e622eb4e3c
原文节选
第十二条（节选）　市、区主管部门可以使用智能化信息系统收集生活垃圾分类管理相关信息，采集相应证据。
许可条件与完整事项
-/
def check_c9757f2a337c_12 : Rule := ⟨.may, none, some "市、区主管部门", .none, "使用智能化信息系统收集生活垃圾分类管理相关信息，采集相应证据"⟩
theorem rule_c9757f2a337c_12 (e : Evidence) :
    review check_c9757f2a337c_12 e = .allowed ↔ established check_c9757f2a337c_12 e :=
  established_iff check_c9757f2a337c_12 e
example : tests check_c9757f2a337c_12 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《深圳市茅洲河流域协同保护规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a765c156f18b0
原文节选
第五条（节选）　遇有特殊情况，市人民政府可以商东莞市人民政府临时召开。
许可条件与完整事项
-/
def check_2a2904070819_5 : Rule := ⟨.may, some "遇有特殊情况", some "市人民政府", .none, "商东莞市人民政府临时召开"⟩
theorem rule_2a2904070819_5 (e : Evidence) :
    review check_2a2904070819_5 e = .allowed ↔ established check_2a2904070819_5 e :=
  established_iff check_2a2904070819_5 e
example : tests check_2a2904070819_5 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《深圳市资源综合利用条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ffef7055bb1
原文节选
第三十六条（节选）　市人民政府可以建立资源综合利用发展专项资金，用于扶持资源综合利用的产业发展、科学研究、教育培训及奖励。
许可条件与完整事项
-/
def check_b8df6aa54308_36 : Rule := ⟨.may, none, some "市人民政府", .none, "建立资源综合利用发展专项资金，用于扶持资源综合利用的产业发展、科学研究、教育培训及奖励"⟩
theorem rule_b8df6aa54308_36 (e : Evidence) :
    review check_b8df6aa54308_36 e = .allowed ↔ established check_b8df6aa54308_36 e :=
  established_iff check_b8df6aa54308_36 e
example : tests check_b8df6aa54308_36 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
