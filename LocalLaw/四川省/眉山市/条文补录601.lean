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

/- 《眉山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191defea8f72260
原文节选
第三十二条（节选）　申请人提交符合要求的告知承诺相关材料的，有关部门应当直接办理政务服务事项；
分句条件义务
-/
def check_3d593e3ad18e_32 : Branch := ⟨.d, "申请人提交符合要求的告知承诺相关材料的", "有关部门", "直接办理政务服务事项", ""⟩
theorem rule_3d593e3ad18e_32 (e) :
    evaluate check_3d593e3ad18e_32 e = .opposed ↔ Violated check_3d593e3ad18e_32 e :=
  conflict_iff _ _
example : tests check_3d593e3ad18e_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《眉山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047879abc789a
原文节选
第四十八条（节选）　不具备集中处理条件的，应当通过自建设施或者委托处置等方式处理污水，不得超过标准排放。
条件下的义务与禁止
-/
def check_e94d9ca5beb4_48 : Branch := ⟨.db, "不具备集中处理条件的", "", "通过自建设施或者委托处置等方式处理污水", "超过标准排放"⟩
theorem rule_e94d9ca5beb4_48 (e) :
    evaluate check_e94d9ca5beb4_48 e = .opposed ↔ Violated check_e94d9ca5beb4_48 e :=
  conflict_iff _ _
example : tests check_e94d9ca5beb4_48 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《眉山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd70c6158
原文节选
第三十七条（节选）　在建设工程规划核实前，应当保持施工现场公示牌及其内容的完整；
分句条件义务
-/
def check_adfa622165bf_37 : Branch := ⟨.d, "在建设工程规划核实前", "", "保持施工现场公示牌及其内容的完整", ""⟩
theorem rule_adfa622165bf_37 (e) :
    evaluate check_adfa622165bf_37 e = .opposed ↔ Violated check_adfa622165bf_37 e :=
  conflict_iff _ _
example : tests check_adfa622165bf_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《眉山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd70c6158
原文节选
第四十五条（节选）　因修改规划给利害关系人合法权益造成损失的，应当委托具备相应资质的评估机构对损失作出评估，并依法给予补偿。
条件下的两项义务
-/
def check_adfa622165bf_45 : Branch := ⟨.dd, "因修改规划给利害关系人合法权益造成损失的", "", "委托具备相应资质的评估机构对损失作出评估", "依法给予补偿"⟩
theorem rule_adfa622165bf_45 (e) :
    evaluate check_adfa622165bf_45 e = .opposed ↔ Violated check_adfa622165bf_45 e :=
  conflict_iff _ _
example : tests check_adfa622165bf_45 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《眉山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd70c6158
原文节选
第四十七条（节选）　修改的城乡规划、城镇规划技术管理规定、建设项目规划设计方案报送审批前，应当按照原审批程序的规定公告公示，听取专家、公众和利害关系人的意见。
分句条件义务
-/
def check_adfa622165bf_47 : Branch := ⟨.d, "修改的城乡规划、城镇规划技术管理规定、建设项目规划设计方案报送审批前", "", "按照原审批程序的规定公告公示，听取专家、公众和利害关系人的意见", ""⟩
theorem rule_adfa622165bf_47 (e) :
    evaluate check_adfa622165bf_47 e = .opposed ↔ Violated check_adfa622165bf_47 e :=
  conflict_iff _ _
example : tests check_adfa622165bf_47 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《眉山市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04787aa5506e1
原文节选
第二十九条（节选）　超过三个月的，应当进行绿化、铺装或者遮盖。
分句条件义务
-/
def check_5ab7482024a3_29 : Branch := ⟨.d, "超过三个月的", "", "进行绿化、铺装或者遮盖", ""⟩
theorem rule_5ab7482024a3_29 (e) :
    evaluate check_5ab7482024a3_29 e = .opposed ↔ Violated check_5ab7482024a3_29 e :=
  conflict_iff _ _
example : tests check_5ab7482024a3_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《眉山市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04787aa5506e1
原文节选
第三十条（节选）　在配套设立专用烟道的商住综合楼开设餐饮服务项目的，应当通过专用烟道排放油烟，不得封堵、改变专用烟道。
条件下的义务与禁止
-/
def check_5ab7482024a3_30 : Branch := ⟨.db, "在配套设立专用烟道的商住综合楼开设餐饮服务项目的", "", "通过专用烟道排放油烟", "封堵、改变专用烟道"⟩
theorem rule_5ab7482024a3_30 (e) :
    evaluate check_5ab7482024a3_30 e = .opposed ↔ Violated check_5ab7482024a3_30 e :=
  conflict_iff _ _
example : tests check_5ab7482024a3_30 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《眉山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dabcf51a05ea
原文节选
第二十四条（节选）　不听劝阻、制止的，应当及时报告有关部门，并协助取证。
条件下的两项义务
-/
def check_35ace803d647_24 : Branch := ⟨.dd, "不听劝阻、制止的", "", "及时报告有关部门", "协助取证"⟩
theorem rule_35ace803d647_24 (e) :
    evaluate check_35ace803d647_24 e = .opposed ↔ Violated check_35ace803d647_24 e :=
  conflict_iff _ _
example : tests check_35ace803d647_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《眉山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401904355877a3096
原文节选
第十三条（节选）　楼栋长参加业主大会会议前，应当事先书面征求其所代表的业主意见，并将经业主本人签字的书面意见在业主大会会议上如实反映。
条件下的两项义务
-/
def check_f8d46ccd85fa_13 : Branch := ⟨.dd, "楼栋长参加业主大会会议前", "", "事先书面征求其所代表的业主意见", "将经业主本人签字的书面意见在业主大会会议上如实反映"⟩
theorem rule_f8d46ccd85fa_13 (e) :
    evaluate check_f8d46ccd85fa_13 e = .opposed ↔ Violated check_f8d46ccd85fa_13 e :=
  conflict_iff _ _
example : tests check_f8d46ccd85fa_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《眉山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401904355877a3096
原文节选
第五十四条（节选）　住宅区内停放车辆的，不得占用消防车通道和公共绿地，不得妨碍行人和其他车辆正常通行。
条件下的两项禁止
-/
def check_f8d46ccd85fa_54 : Branch := ⟨.bb, "住宅区内停放车辆的", "", "占用消防车通道和公共绿地", "妨碍行人和其他车辆正常通行"⟩
theorem rule_f8d46ccd85fa_54 (e) :
    evaluate check_f8d46ccd85fa_54 e = .opposed ↔ Violated check_f8d46ccd85fa_54 e :=
  conflict_iff _ _
example : tests check_f8d46ccd85fa_54 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《眉山市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047876ad67897
原文节选
第四十条（节选）　发现入厂水不符合水质标准或者出厂水质不符合饮用水卫生标准的，应当及时采取相应措施，并向所在地市、区县人民政府环境保护和水行政主管部门报告；
条件下的两项义务
-/
def check_004236776583_40 : Branch := ⟨.dd, "发现入厂水不符合水质标准或者出厂水质不符合饮用水卫生标准的", "", "及时采取相应措施", "向所在地市、区县人民政府环境保护和水行政主管部门报告"⟩
theorem rule_004236776583_40 (e) :
    evaluate check_004236776583_40 e = .opposed ↔ Violated check_004236776583_40 e :=
  conflict_iff _ _
example : tests check_004236776583_40 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
