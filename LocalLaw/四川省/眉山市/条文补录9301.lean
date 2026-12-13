import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《眉山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047879abc789a
原文节选
第四十三条（节选）　厕所粪污应当按照以下模式分类处置：（一）接入市政管网集中处置；（二）未纳入市政管网，但已经无害化处理后未达到排放标准的，应当资源化利用或者运送至污水处理厂集中处置；（三）不能及时无害化处理或者资源化利用的，应当建设密闭贮粪池集中贮存。
按项核对办理要求
-/
def check_e94d9ca5beb4_43 : Rule :=
  ⟨"厕所粪污应当按照以下模式分类处置：", .duty, ["接入市政管网集中处置", "未纳入市政管网，但已经无害化处理后未达到排放标准的，应当资源化利用或者运送至污水处理厂集中处置", "不能及时无害化处理或者资源化利用的，应当建设密闭贮粪池集中贮存"]⟩
theorem rule_e94d9ca5beb4_43 (i : Nat) (e : Evidence) :
    review check_e94d9ca5beb4_43 i e = positive check_e94d9ca5beb4_43.mode ↔
    e.scope check_e94d9ca5beb4_43.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e94d9ca5beb4_43 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e94d9ca5beb4_43 i e
example : tests check_e94d9ca5beb4_43 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《眉山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401904355877a3096
原文节选
第二十七条（节选）　业主委员会应当及时向全体业主公布下列情况和资料，接受全体业主监督：（一）管理规约、业主大会议事规则；（二）业主大会和业主委员会的决定；（三）经过选聘确定的物业服务人及物业服务合同；（四）业主委员会委员的姓名、职务、联系方式、物业服务费支付情况等；（五）业主委员会的履职情况；（六）物业共有部分及共用设施设备的使用和收益情况；（七）业主大会、业主委员会工作经费收支情况，业主委员会委员工作补贴等费用情况；（八）住宅专项维修资金的筹集、使用情况；（九）其他应当向业主公开的情况和资料。
按项核对办理要求
-/
def check_f8d46ccd85fa_27 : Rule :=
  ⟨"业主委员会应当及时向全体业主公布下列情况和资料，接受全体业主监督：", .duty, ["管理规约、业主大会议事规则", "业主大会和业主委员会的决定", "经过选聘确定的物业服务人及物业服务合同", "业主委员会委员的姓名、职务、联系方式、物业服务费支付情况等", "业主委员会的履职情况", "物业共有部分及共用设施设备的使用和收益情况", "业主大会、业主委员会工作经费收支情况，业主委员会委员工作补贴等费用情况", "住宅专项维修资金的筹集、使用情况", "其他应当向业主公开的情况和资料"]⟩
theorem rule_f8d46ccd85fa_27 (i : Nat) (e : Evidence) :
    review check_f8d46ccd85fa_27 i e = positive check_f8d46ccd85fa_27.mode ↔
    e.scope check_f8d46ccd85fa_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f8d46ccd85fa_27 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f8d46ccd85fa_27 i e
example : tests check_f8d46ccd85fa_27 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《眉山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401904355877a3096
原文节选
第三十一条（节选）　建设单位在销售物业时，应当以书面说明和图纸形式在销售现场显著位置向买受人明示下列内容：（一）物业服务区域的范围；（二）前期物业服务合同及物业管理方案；（三）临时管理规约；（四）物业服务用房、业主委员会议事活动用房的位置及面积；（五）物业共有部分及共用设施设备的名称、位置及面积；（六）规划用于停放机动车、非机动车的车位、车库位置、数量及权属；（七）规划公共绿地的位置和面积；（八）生活垃圾收集站点、公厕等其他需要明示的场所和设施设备。
按项核对办理要求
-/
def check_f8d46ccd85fa_31 : Rule :=
  ⟨"建设单位在销售物业时，应当以书面说明和图纸形式在销售现场显著位置向买受人明示下列内容：", .duty, ["物业服务区域的范围", "前期物业服务合同及物业管理方案", "临时管理规约", "物业服务用房、业主委员会议事活动用房的位置及面积", "物业共有部分及共用设施设备的名称、位置及面积", "规划用于停放机动车、非机动车的车位、车库位置、数量及权属", "规划公共绿地的位置和面积", "生活垃圾收集站点、公厕等其他需要明示的场所和设施设备"]⟩
theorem rule_f8d46ccd85fa_31 (i : Nat) (e : Evidence) :
    review check_f8d46ccd85fa_31 i e = positive check_f8d46ccd85fa_31.mode ↔
    e.scope check_f8d46ccd85fa_31.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f8d46ccd85fa_31 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f8d46ccd85fa_31 i e
example : tests check_f8d46ccd85fa_31 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
