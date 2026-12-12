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

/- 《湖州市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de15ab09b0e61
原文节选
第六条（节选）　劝阻、制止无效的，应当向有关行政主管部门报告并协助处理。
分句条件义务
-/
def check_cc49ff1c59b4_6 : Branch := ⟨.d, "劝阻、制止无效的", "", "向有关行政主管部门报告并协助处理", ""⟩
theorem rule_cc49ff1c59b4_6 (e) :
    evaluate check_cc49ff1c59b4_6 e = .opposed ↔ Violated check_cc49ff1c59b4_6 e :=
  conflict_iff _ _
example : tests check_cc49ff1c59b4_6 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c881129e4f90
原文节选
第十三条（节选）　发现不符合食品安全标准的，应当要求入场销售者立即停止销售，并向市场监督管理部门报告；
条件下的两项义务
-/
def check_c6dcdc1f69a7_13 : Branch := ⟨.dd, "发现不符合食品安全标准的", "", "要求入场销售者立即停止销售", "向市场监督管理部门报告"⟩
theorem rule_c6dcdc1f69a7_13 (e) :
    evaluate check_c6dcdc1f69a7_13 e = .opposed ↔ Violated check_c6dcdc1f69a7_13 e :=
  conflict_iff _ _
example : tests check_c6dcdc1f69a7_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖州市大气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b28a66c329e
原文节选
第十六条（节选）　重新检测不合格的，不得上道路行驶。
分句条件禁止
-/
def check_7dcdbfa21c99_16 : Branch := ⟨.b, "重新检测不合格的", "", "上道路行驶", ""⟩
theorem rule_7dcdbfa21c99_16 (e) :
    evaluate check_7dcdbfa21c99_16 e = .opposed ↔ Violated check_7dcdbfa21c99_16 e :=
  conflict_iff _ _
example : tests check_7dcdbfa21c99_16 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖州市大气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b28a66c329e
原文节选
第十九条（节选）　不能密闭的，应当设置不低于堆放物高度的严密围挡，并采取地面硬化、遮盖、喷淋、冲洗等有效措施防治扬尘污染。
条件下的两项义务
-/
def check_7dcdbfa21c99_19 : Branch := ⟨.dd, "不能密闭的", "", "设置不低于堆放物高度的严密围挡", "采取地面硬化、遮盖、喷淋、冲洗等有效措施防治扬尘污染"⟩
theorem rule_7dcdbfa21c99_19 (e) :
    evaluate check_7dcdbfa21c99_19 e = .opposed ↔ Violated check_7dcdbfa21c99_19 e :=
  conflict_iff _ _
example : tests check_7dcdbfa21c99_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b2975734178
原文节选
第六条（节选）　任何单位和个人应当尊重市容和环境卫生工作人员的劳动，不得妨碍市容和环境卫生工作人员正常作业。
义务与禁止
-/
def check_772446791586_6 : Branch := ⟨.db, "", "任何单位和个人", "尊重市容和环境卫生工作人员的劳动", "妨碍市容和环境卫生工作人员正常作业"⟩
theorem rule_772446791586_6 (e) :
    evaluate check_772446791586_6 e = .opposed ↔ Violated check_772446791586_6 e :=
  conflict_iff _ _
example : tests check_772446791586_6 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《湖州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b2975734178
原文节选
第三十五条（节选）　生活垃圾收集、运输单位应当将分类收集的生活垃圾及时运输至规定的处置地点，不得将分类投放的生活垃圾混合收集、运输。
义务与禁止
-/
def check_772446791586_35 : Branch := ⟨.db, "", "生活垃圾收集、运输单位", "将分类收集的生活垃圾及时运输至规定的处置地点", "将分类投放的生活垃圾混合收集、运输"⟩
theorem rule_772446791586_35 (e) :
    evaluate check_772446791586_35 e = .opposed ↔ Violated check_772446791586_35 e :=
  conflict_iff _ _
example : tests check_772446791586_35 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《湖州市智能网联车辆产业创新发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bae7cbf4adc
原文节选
第二十二条（节选）　具有相应导航电子地图制作测绘资质的单位使用智能网联车辆开展测绘活动的，应当依法采取技术保护措施、制定相关管理制度，保障地理信息数据在采集、收集、存储、传输和处理以及地图制作等活动中的安全。
分句条件义务
-/
def check_88b65eb38de8_22 : Branch := ⟨.d, "具有相应导航电子地图制作测绘资质的单位使用智能网联车辆开展测绘活动的", "", "依法采取技术保护措施、制定相关管理制度，保障地理信息数据在采集、收集、存储、传输和处理以及地图制作等活动中的安全", ""⟩
theorem rule_88b65eb38de8_22 (e) :
    evaluate check_88b65eb38de8_22 e = .opposed ↔ Violated check_88b65eb38de8_22 e :=
  conflict_iff _ _
example : tests check_88b65eb38de8_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖州市法治乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bb8874bf788f
原文节选
第十二条（节选）　村民提出意见的，村民委员会应当及时研究和反馈。
分句条件义务
-/
def check_595fdbf562f6_12 : Branch := ⟨.d, "村民提出意见的", "村民委员会", "及时研究和反馈", ""⟩
theorem rule_595fdbf562f6_12 (e) :
    evaluate check_595fdbf562f6_12 e = .opposed ↔ Violated check_595fdbf562f6_12 e :=
  conflict_iff _ _
example : tests check_595fdbf562f6_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖州市法治乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bb8874bf788f
原文节选
第十八条（节选）　各级人民政府应当规范村级组织协助政府工作事项，不得随意增加村级组织工作负担；
义务与禁止
-/
def check_595fdbf562f6_18 : Branch := ⟨.db, "", "各级人民政府", "规范村级组织协助政府工作事项", "随意增加村级组织工作负担"⟩
theorem rule_595fdbf562f6_18 (e) :
    evaluate check_595fdbf562f6_18 e = .opposed ↔ Violated check_595fdbf562f6_18 e :=
  conflict_iff _ _
example : tests check_595fdbf562f6_18 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《湖州市法治乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bb8874bf788f
原文节选
第三十五条（节选）　任何单位和个人不得破坏、损坏或者非法占用村道，不得侵占、损坏或者擅自移动、拆除村道附属设施。
两项禁止
-/
def check_595fdbf562f6_35 : Branch := ⟨.bb, "", "任何单位和个人", "破坏、损坏或者非法占用村道", "侵占、损坏或者擅自移动、拆除村道附属设施"⟩
theorem rule_595fdbf562f6_35 (e) :
    evaluate check_595fdbf562f6_35 e = .opposed ↔ Violated check_595fdbf562f6_35 e :=
  conflict_iff _ _
example : tests check_595fdbf562f6_35 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《湖州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdfc1fea2f4a
原文节选
第三十八条（节选）　劝阻、制止无效的，应当向有关行政主管部门报告并协助处理。
分句条件义务
-/
def check_4b20664d0edc_38 : Branch := ⟨.d, "劝阻、制止无效的", "", "向有关行政主管部门报告并协助处理", ""⟩
theorem rule_4b20664d0edc_38 (e) :
    evaluate check_4b20664d0edc_38 e = .opposed ↔ Violated check_4b20664d0edc_38 e :=
  conflict_iff _ _
example : tests check_4b20664d0edc_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdfc1fea2f4a
原文节选
第四十二条（节选）　物业服务人、垃圾分类服务企业、业主委员会发现投放人不按照分类要求投放的，应当要求其改正；
分句条件义务
-/
def check_4b20664d0edc_42 : Branch := ⟨.d, "物业服务人、垃圾分类服务企业、业主委员会发现投放人不按照分类要求投放的", "", "要求其改正", ""⟩
theorem rule_4b20664d0edc_42 (e) :
    evaluate check_4b20664d0edc_42 e = .opposed ↔ Violated check_4b20664d0edc_42 e :=
  conflict_iff _ _
example : tests check_4b20664d0edc_42 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖州市生态文明典范城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b294fc64177
原文节选
第七十条（节选）　生态环境等部门接到举报后，应当及时处理和反馈，并对举报人的相关信息予以保密。
条件下的两项义务
-/
def check_8e345b48dcf6_70 : Branch := ⟨.dd, "生态环境等部门接到举报后", "", "及时处理和反馈", "对举报人的相关信息予以保密"⟩
theorem rule_8e345b48dcf6_70 (e) :
    evaluate check_8e345b48dcf6_70 e = .opposed ↔ Violated check_8e345b48dcf6_70 e :=
  conflict_iff _ _
example : tests check_8e345b48dcf6_70 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖州市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fc5986ce713e
原文节选
第九条（节选）　电梯交付使用后，电梯制造单位、维护保养单位不得以设置主板控制器密码等方式，影响电梯的安全使用和维护保养。
分句条件禁止
-/
def check_f53673ae11d6_9 : Branch := ⟨.b, "电梯交付使用后", "电梯制造单位、维护保养单位", "以设置主板控制器密码等方式，影响电梯的安全使用和维护保养", ""⟩
theorem rule_f53673ae11d6_9 (e) :
    evaluate check_f53673ae11d6_9 e = .opposed ↔ Violated check_f53673ae11d6_9 e :=
  conflict_iff _ _
example : tests check_f53673ae11d6_9 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖州市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b29210f416b
原文节选
第九条（节选）　历史文化（传统）村落开展村庄设计的，应当根据保护规划，加强对古桥、古宅、古树以及具有地域文化的建（构）筑物等的保护。
分句条件义务
-/
def check_bc287a6484ac_9 : Branch := ⟨.d, "历史文化（传统）村落开展村庄设计的", "", "根据保护规划，加强对古桥、古宅、古树以及具有地域文化的建（构）筑物等的保护", ""⟩
theorem rule_bc287a6484ac_9 (e) :
    evaluate check_bc287a6484ac_9 e = .opposed ↔ Violated check_bc287a6484ac_9 e :=
  conflict_iff _ _
example : tests check_bc287a6484ac_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖州市车辆停放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0e981403c2f
原文节选
第二十二条（节选）　存在价格违法行为的，应当及时依法处理。
分句条件义务
-/
def check_613df14624c2_22 : Branch := ⟨.d, "存在价格违法行为的", "", "及时依法处理", ""⟩
theorem rule_613df14624c2_22 (e) :
    evaluate check_613df14624c2_22 e = .opposed ↔ Violated check_613df14624c2_22 e :=
  conflict_iff _ _
example : tests check_613df14624c2_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
