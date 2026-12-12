import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《石嘴山市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30d47cc763fd
原文节选
第十六条（节选）　利用公园、广场、道路以及公交场站等公共设施、地下空间资源建设公共停车场的，应当符合人民防空工程防护标准、防灾减灾及有关建设标准和规范，不得影响原有设施的使用功能和安全。
条件下的义务与禁止
-/
def check_7678dc79ca7b_16 : Branch := ⟨.db, "利用公园、广场、道路以及公交场站等公共设施、地下空间资源建设公共停车场的", "", "符合人民防空工程防护标准、防灾减灾及有关建设标准和规范", "影响原有设施的使用功能和安全"⟩
theorem rule_7678dc79ca7b_16 (e) :
    evaluate check_7678dc79ca7b_16 e = .opposed ↔ Violated check_7678dc79ca7b_16 e :=
  conflict_iff _ _
example : tests check_7678dc79ca7b_16 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《石嘴山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742a28a1b573be
原文节选
第十八条（节选）　携带犬只乘坐其他交通工具的，应当采取安全措施，并征得驾驶员同意；
条件下的两项义务
-/
def check_cd3283d9c163_18 : Branch := ⟨.dd, "携带犬只乘坐其他交通工具的", "", "采取安全措施", "征得驾驶员同意"⟩
theorem rule_cd3283d9c163_18 (e) :
    evaluate check_cd3283d9c163_18 e = .opposed ↔ Violated check_cd3283d9c163_18 e :=
  conflict_iff _ _
example : tests check_cd3283d9c163_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《石嘴山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742a28a1b573be
原文节选
第十九条（节选）　因免疫、登记、诊疗等正当事由需要户外携带的，应当将犬只装入犬笼。
分句条件义务
-/
def check_cd3283d9c163_19 : Branch := ⟨.d, "因免疫、登记、诊疗等正当事由需要户外携带的", "", "将犬只装入犬笼", ""⟩
theorem rule_cd3283d9c163_19 (e) :
    evaluate check_cd3283d9c163_19 e = .opposed ↔ Violated check_cd3283d9c163_19 e :=
  conflict_iff _ _
example : tests check_cd3283d9c163_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《石嘴山市工业企业大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f8425e2687
原文节选
第五条（节选）　造成大气污染的，应当实施治理并对所造成的损害依法承担责任。
分句条件义务
-/
def check_cf4631e12b72_5 : Branch := ⟨.d, "造成大气污染的", "", "实施治理并对所造成的损害依法承担责任", ""⟩
theorem rule_cf4631e12b72_5 (e) :
    evaluate check_cf4631e12b72_5 e = .opposed ↔ Violated check_cf4631e12b72_5 e :=
  conflict_iff _ _
example : tests check_cf4631e12b72_5 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《石嘴山市工业企业大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f8425e2687
原文节选
第二十条（节选）　回收利用装置不能正常作业的，应当及时修复或者更新；
分句条件义务
-/
def check_cf4631e12b72_20 : Branch := ⟨.d, "回收利用装置不能正常作业的", "", "及时修复或者更新", ""⟩
theorem rule_cf4631e12b72_20 (e) :
    evaluate check_cf4631e12b72_20 e = .opposed ↔ Violated check_cf4631e12b72_20 e :=
  conflict_iff _ _
example : tests check_cf4631e12b72_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《石嘴山市工业企业大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f8425e2687
原文节选
第二十一条（节选）　重污染天气预警信息发布后，市人民政府及其有关部门应当通过电视、广播、网络、短信等告知公众采取健康防护措施，指导公众出行和调整其他相关社会活动。
分句条件义务
-/
def check_cf4631e12b72_21 : Branch := ⟨.d, "重污染天气预警信息发布后", "市人民政府及其有关部门", "通过电视、广播、网络、短信等告知公众采取健康防护措施，指导公众出行和调整其他相关社会活动", ""⟩
theorem rule_cf4631e12b72_21 (e) :
    evaluate check_cf4631e12b72_21 e = .opposed ↔ Violated check_cf4631e12b72_21 e :=
  conflict_iff _ _
example : tests check_cf4631e12b72_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《石嘴山市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f9f88326a1
原文节选
第九条（节选）　对实名举报内容查证属实的，应当按照规定给予奖励。
分句条件义务
-/
def check_5a84f254ab96_9 : Branch := ⟨.d, "对实名举报内容查证属实的", "", "按照规定给予奖励", ""⟩
theorem rule_5a84f254ab96_9 (e) :
    evaluate check_5a84f254ab96_9 e = .opposed ↔ Violated check_5a84f254ab96_9 e :=
  conflict_iff _ _
example : tests check_5a84f254ab96_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《石嘴山市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ef79cc7e13
原文节选
第二十条（节选）　在工业遗产保护范围及其建设控制地带实施与工业遗产保护相关的建设工程时，应当符合工业遗产保护要求和安全、防灾等相关规定，并征求市人民政府工业和信息化主管部门的意见。
条件下的两项义务
-/
def check_5d52a1278cf9_20 : Branch := ⟨.dd, "在工业遗产保护范围及其建设控制地带实施与工业遗产保护相关的建设工程时", "", "符合工业遗产保护要求和安全、防灾等相关规定", "征求市人民政府工业和信息化主管部门的意见"⟩
theorem rule_5d52a1278cf9_20 (e) :
    evaluate check_5d52a1278cf9_20 e = .opposed ↔ Violated check_5d52a1278cf9_20 e :=
  conflict_iff _ _
example : tests check_5d52a1278cf9_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《石嘴山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037f98abf3059
原文节选
第四十三条（节选）　从事市容和环境卫生作业服务的，应当遵循市容和环境卫生作业服务规范，应当达到城市环境卫生标准和合同约定的标准。
条件下的两项义务
-/
def check_049b5ff1637b_43 : Branch := ⟨.dd, "从事市容和环境卫生作业服务的", "", "遵循市容和环境卫生作业服务规范", "达到城市环境卫生标准和合同约定的标准"⟩
theorem rule_049b5ff1637b_43 (e) :
    evaluate check_049b5ff1637b_43 e = .opposed ↔ Violated check_049b5ff1637b_43 e :=
  conflict_iff _ _
example : tests check_049b5ff1637b_43 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《石嘴山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6e90508f4827
原文节选
第三十七条（节选）　业主或者物业使用人未签订装饰装修服务协议或者违反相关规定及装饰装修服务协议的，物业服务人应当及时劝阻；
分句条件义务
-/
def check_e18d872fbe8c_37 : Branch := ⟨.d, "业主或者物业使用人未签订装饰装修服务协议或者违反相关规定及装饰装修服务协议的", "物业服务人", "及时劝阻", ""⟩
theorem rule_e18d872fbe8c_37 (e) :
    evaluate check_e18d872fbe8c_37 e = .opposed ↔ Violated check_e18d872fbe8c_37 e :=
  conflict_iff _ _
example : tests check_e18d872fbe8c_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《石嘴山市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f8f138268e
原文节选
第十条（节选）　供水单位应当按照取水计划取水，不得超计划取水。
义务与禁止
-/
def check_ee218804171f_10 : Branch := ⟨.db, "", "供水单位", "按照取水计划取水", "超计划取水"⟩
theorem rule_ee218804171f_10 (e) :
    evaluate check_ee218804171f_10 e = .opposed ↔ Violated check_ee218804171f_10 e :=
  conflict_iff _ _
example : tests check_ee218804171f_10 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

end LocalLaw.Supplement
