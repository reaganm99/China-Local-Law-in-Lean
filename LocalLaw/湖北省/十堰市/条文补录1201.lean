import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《十堰市住宅小区物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6cf4e33a10d3
原文节选
第二十九条（节选）　房屋主管部门应当每年按照一定比例对公共收益审计情况进行抽查。
逐年办理
-/
def check_2c1429b4073b_29 : Rule := ⟨.period, "房屋主管部门", "每年", "按照一定比例对公共收益审计情况进行抽查"⟩
theorem rule_2c1429b4073b_29 (e : Evidence) :
    review check_2c1429b4073b_29 e = .complete ↔ fulfilled check_2c1429b4073b_29 e :=
  complete_iff check_2c1429b4073b_29 e
example : tests check_2c1429b4073b_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《十堰市住宅小区物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6cf4e33a10d3
原文节选
第四十五条（节选）　劝阻、制止无效的，应当及时向街道办事处、乡镇人民政府和有关行政主管部门报告，
及时办理
-/
def check_2c1429b4073b_45 : Rule := ⟨.time, "劝阻、制止无效的，", "及时", "向街道办事处、乡镇人民政府和有关行政主管部门报告"⟩
theorem rule_2c1429b4073b_45 (e : Evidence) :
    review check_2c1429b4073b_45 e = .complete ↔ fulfilled check_2c1429b4073b_45 e :=
  complete_iff check_2c1429b4073b_45 e
example : tests check_2c1429b4073b_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《十堰市住宅小区物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6cf4e33a10d3
原文节选
第四十七条（节选）　物业服务人应当定期维护管理共用消防设施、器材以及消防安全标志，
周期办理
-/
def check_2c1429b4073b_47 : Rule := ⟨.period, "物业服务人", "定期", "维护管理共用消防设施、器材以及消防安全标志"⟩
theorem rule_2c1429b4073b_47 (e : Evidence) :
    review check_2c1429b4073b_47 e = .complete ↔ fulfilled check_2c1429b4073b_47 e :=
  complete_iff check_2c1429b4073b_47 e
example : tests check_2c1429b4073b_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《十堰市住宅小区物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6cf4e33a10d3
原文节选
第五十八条（节选）　其他执法主体应当及时向房屋主管部门通报行政处罚信息。
及时办理
-/
def check_2c1429b4073b_58 : Rule := ⟨.time, "其他执法主体", "及时", "向房屋主管部门通报行政处罚信息"⟩
theorem rule_2c1429b4073b_58 (e : Evidence) :
    review check_2c1429b4073b_58 e = .complete ↔ fulfilled check_2c1429b4073b_58 e :=
  complete_iff check_2c1429b4073b_58 e
example : tests check_2c1429b4073b_58 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《十堰市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e35181d6591
原文节选
第十九条（节选）　农业生产经营者应当及时收集和妥善处理秸秆，
及时办理
-/
def check_2fa121d39c19_19 : Rule := ⟨.time, "农业生产经营者", "及时", "收集和妥善处理秸秆"⟩
theorem rule_2fa121d39c19_19 (e : Evidence) :
    review check_2fa121d39c19_19 e = .complete ↔ fulfilled check_2fa121d39c19_19 e :=
  complete_iff check_2fa121d39c19_19 e
example : tests check_2fa121d39c19_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《十堰市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3452a84e65
原文节选
第十三条（节选）　设置大型户外广告，应当按照法律法规规定办理审批手续。
依指定依据办理
-/
def check_cc817380cd62_13 : Rule := ⟨.basis, "设置大型户外广告，", "按照法律法规规定", "办理审批手续"⟩
theorem rule_cc817380cd62_13 (e : Evidence) :
    review check_cc817380cd62_13 e = .complete ↔ fulfilled check_cc817380cd62_13 e :=
  complete_iff check_cc817380cd62_13 e
example : tests check_cc817380cd62_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《十堰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e359b2e65a7
原文节选
第三十五条（节选）　市、县（市、区）精神文明建设工作机构应当依照国家、省有关社会信用信息管理的规定建立文明行为记录制度，
依指定依据办理
-/
def check_5a029a726531_35 : Rule := ⟨.basis, "市、县（市、区）精神文明建设工作机构", "依照国家、省有关社会信用信息管理的规定", "建立文明行为记录制度"⟩
theorem rule_5a029a726531_35 (e : Evidence) :
    review check_5a029a726531_35 e = .complete ↔ fulfilled check_5a029a726531_35 e :=
  complete_iff check_5a029a726531_35 e
example : tests check_5a029a726531_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《十堰市燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941beabbde7f70
原文节选
第十七条（节选）　因施工不当造成燃气设施损坏的，建设单位、施工单位应当立即通知燃气经营者，
立即办理
-/
def check_0a8b83b4af27_17 : Rule := ⟨.time, "因施工不当造成燃气设施损坏的，建设单位、施工单位", "立即", "通知燃气经营者"⟩
theorem rule_0a8b83b4af27_17 (e : Evidence) :
    review check_0a8b83b4af27_17 e = .complete ↔ fulfilled check_0a8b83b4af27_17 e :=
  complete_iff check_0a8b83b4af27_17 e
example : tests check_0a8b83b4af27_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《十堰市燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941beabbde7f70
原文节选
第二十条（节选）　依法取得管道燃气特许经营权的企业应当按照有关规定签订特许经营协议。
依指定依据办理
-/
def check_0a8b83b4af27_20 : Rule := ⟨.basis, "依法取得管道燃气特许经营权的企业", "按照有关规定", "签订特许经营协议"⟩
theorem rule_0a8b83b4af27_20 (e : Evidence) :
    review check_0a8b83b4af27_20 e = .complete ↔ fulfilled check_0a8b83b4af27_20 e :=
  complete_iff check_0a8b83b4af27_20 e
example : tests check_0a8b83b4af27_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《十堰市燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941beabbde7f70
原文节选
第四十四条（节选）　市、县（市、区）燃气主管部门应当会同相关部门编制本行政区域内的燃气安全事故应急预案，
会同办理
-/
def check_0a8b83b4af27_44 : Rule := ⟨.joint, "市、县（市、区）燃气主管部门", "会同相关部门", "编制本行政区域内的燃气安全事故应急预案"⟩
theorem rule_0a8b83b4af27_44 (e : Evidence) :
    review check_0a8b83b4af27_44 e = .complete ↔ fulfilled check_0a8b83b4af27_44 e :=
  complete_iff check_0a8b83b4af27_44 e
example : tests check_0a8b83b4af27_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《十堰市生态文明建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3563a24e8c
原文节选
第二十六条（节选）　温室气体重点排放单位，应当按照国家规定履行强制减排责任。
依指定依据办理
-/
def check_c55f873407d4_26 : Rule := ⟨.basis, "温室气体重点排放单位，", "按照国家规定", "履行强制减排责任"⟩
theorem rule_c55f873407d4_26 (e : Evidence) :
    review check_c55f873407d4_26 e = .complete ↔ fulfilled check_c55f873407d4_26 e :=
  complete_iff check_c55f873407d4_26 e
example : tests check_c55f873407d4_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《十堰市社会保障卡一卡通服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01857a6a03602784
原文节选
第九条（节选）　市、县（市、区）人民政府及其有关部门应当向社会公布社会保障卡一卡通应用服务事项的申请条件、基本流程、办理时限等信息。
社会公开
-/
def check_60a17cdb9197_9 : Rule := ⟨.publicNotice, "市、县（市、区）人民政府及其有关部门", "向社会", "公布社会保障卡一卡通应用服务事项的申请条件、基本流程、办理时限等信息"⟩
theorem rule_60a17cdb9197_9 (e : Evidence) :
    review check_60a17cdb9197_9 e = .complete ↔ fulfilled check_60a17cdb9197_9 e :=
  complete_iff check_60a17cdb9197_9 e
example : tests check_60a17cdb9197_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《十堰市绿松石资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e34e2cb4e74
原文节选
第十三条（节选）　市自然资源及其他相关主管部门应当及时调查处理，
及时办理
-/
def check_b0528f446874_13 : Rule := ⟨.time, "市自然资源及其他相关主管部门", "及时", "调查处理"⟩
theorem rule_b0528f446874_13 (e : Evidence) :
    review check_b0528f446874_13 e = .complete ↔ fulfilled check_b0528f446874_13 e :=
  complete_iff check_b0528f446874_13 e
example : tests check_b0528f446874_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
