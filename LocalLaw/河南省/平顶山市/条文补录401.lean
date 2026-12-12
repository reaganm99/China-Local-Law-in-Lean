import LocalLaw.Conditional

/- 按一个条号中的一整句建模，省略其余句，规范空格及换行。版本与条号见每段原文。
duty 和 ban 三项依次为条件、句内另列的主体、行为。主体为空时须根据语境确定。
both 三项依次为主体、首项义务、并列义务。两项都履行才记为符合。
输入须针对同一事件，先核对主体、语境、时间、例外和其他适用前提。标签内部的事实由外部核实。
probes 的六组输入（适用前提、行为一、行为二）依次是
（是，是，是）（是，否，待核）（是，是，否）（是，待核，是）（否，否，否）（待核，是，是）。
结果只反映与所选规范的关系，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conditional

/- 《平顶山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182112af88e3361
原文节选
第八条（节选）　申请材料齐全、符合法定形式的，相关部门应当当场办结。
条件义务
-/
def check_06d138934ef5_8 : Clause := .duty "申请材料齐全、符合法定形式的" "相关部门" "当场办结"
theorem rule_06d138934ef5_8 (f : Key → Fact) :
    evaluate check_06d138934ef5_8 f = .opposed ↔ Opposed check_06d138934ef5_8 f :=
  opposed_iff _ _
example : probes check_06d138934ef5_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《平顶山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182112af88e3361
原文节选
第九条（节选）　申请人提供虚假材料申请登记或者备案的，应当依法承担相应法律责任。
条件义务
-/
def check_06d138934ef5_9 : Clause := .duty "申请人提供虚假材料申请登记或者备案的" "" "依法承担相应法律责任"
theorem rule_06d138934ef5_9 (f : Key → Fact) :
    evaluate check_06d138934ef5_9 f = .opposed ↔ Opposed check_06d138934ef5_9 f :=
  opposed_iff _ _
example : probes check_06d138934ef5_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《平顶山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182112af88e3361
原文节选
第十条（节选）　适用简易注销登记程序的，企业应当通过国家企业信用信息公示系统进行公告。
条件义务
-/
def check_06d138934ef5_10 : Clause := .duty "适用简易注销登记程序的" "企业" "通过国家企业信用信息公示系统进行公告"
theorem rule_06d138934ef5_10 (f : Key → Fact) :
    evaluate check_06d138934ef5_10 f = .opposed ↔ Opposed check_06d138934ef5_10 f :=
  opposed_iff _ _
example : probes check_06d138934ef5_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《平顶山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182112af88e3361
原文节选
第十九条（节选）　各级人民政府及有关部门对符合资质条件的中介服务机构已作出评估认证的，不得要求市场主体重复评估认证。
条件禁止
-/
def check_06d138934ef5_19 : Clause := .ban "各级人民政府及有关部门对符合资质条件的中介服务机构已作出评估认证的" "" "要求市场主体重复评估认证"
theorem rule_06d138934ef5_19 (f : Key → Fact) :
    evaluate check_06d138934ef5_19 f = .opposed ↔ Opposed check_06d138934ef5_19 f :=
  opposed_iff _ _
example : probes check_06d138934ef5_19 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《平顶山市城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb12e2008451f
原文节选
第十二条（节选）　在城市、镇规划区内进行建筑物、构筑物、道路管线和其他工程建设的，建设单位或者个人应当向城乡规划主管部门或者省人民政府确定的镇人民政府申请办理建设工程规划许可证。
条件义务
-/
def check_fc9e81568cf3_12 : Clause := .duty "在城市、镇规划区内进行建筑物、构筑物、道路管线和其他工程建设的" "建设单位或者个人" "向城乡规划主管部门或者省人民政府确定的镇人民政府申请办理建设工程规划许可证"
theorem rule_fc9e81568cf3_12 (f : Key → Fact) :
    evaluate check_fc9e81568cf3_12 f = .opposed ↔ Opposed check_fc9e81568cf3_12 f :=
  opposed_iff _ _
example : probes check_fc9e81568cf3_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《平顶山市城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb12e2008451f
原文节选
第十五条（节选）　依法需要水利、生态环境、文化广电和旅游等有关部门出具审查意见的，应当由有关部门提出审查意见。
条件义务
-/
def check_fc9e81568cf3_15 : Clause := .duty "依法需要水利、生态环境、文化广电和旅游等有关部门出具审查意见的" "" "由有关部门提出审查意见"
theorem rule_fc9e81568cf3_15 (f : Key → Fact) :
    evaluate check_fc9e81568cf3_15 f = .opposed ↔ Opposed check_fc9e81568cf3_15 f :=
  opposed_iff _ _
example : probes check_fc9e81568cf3_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《平顶山市城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb12e2008451f
原文节选
第二十四条（节选）　当事人未按照通知要求停止违法行为的，市城乡规划主管部门应当在送达《责令停止违法行为通知书》后二个工作日内上报市人民政府。
条件义务
-/
def check_fc9e81568cf3_24 : Clause := .duty "当事人未按照通知要求停止违法行为的" "市城乡规划主管部门" "在送达《责令停止违法行为通知书》后二个工作日内上报市人民政府"
theorem rule_fc9e81568cf3_24 (f : Key → Fact) :
    evaluate check_fc9e81568cf3_24 f = .opposed ↔ Opposed check_fc9e81568cf3_24 f :=
  opposed_iff _ _
example : probes check_fc9e81568cf3_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《平顶山市城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb12e2008451f
原文节选
第三十一条（节选）　处理机关对违法建筑物、构筑物、设施等依法实施强制拆除的，应当发布强制拆除公告。
条件义务
-/
def check_fc9e81568cf3_31 : Clause := .duty "处理机关对违法建筑物、构筑物、设施等依法实施强制拆除的" "" "发布强制拆除公告"
theorem rule_fc9e81568cf3_31 (f : Key → Fact) :
    evaluate check_fc9e81568cf3_31 f = .opposed ↔ Opposed check_fc9e81568cf3_31 f :=
  opposed_iff _ _
example : probes check_fc9e81568cf3_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《平顶山市城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb12e2008451f
原文节选
第三十四条（节选）　采取以上强制措施的，应当在二十四小时内补办批准手续。
条件义务
-/
def check_fc9e81568cf3_34 : Clause := .duty "采取以上强制措施的" "" "在二十四小时内补办批准手续"
theorem rule_fc9e81568cf3_34 (f : Key → Fact) :
    evaluate check_fc9e81568cf3_34 f = .opposed ↔ Opposed check_fc9e81568cf3_34 f :=
  opposed_iff _ _
example : probes check_fc9e81568cf3_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《平顶山市城区机动车停车服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a80699bf20b5f
原文节选
第十一条（节选）　城市管理部门应当会同公安机关交通管理部门定期对路内停车泊位进行评估，并根据评估结果进行调整。
并列义务
-/
def check_93cc26c20709_11 : Clause := .both "城市管理部门" "会同公安机关交通管理部门定期对路内停车泊位进行评估" "根据评估结果进行调整"
theorem rule_93cc26c20709_11 (f : Key → Fact) :
    evaluate check_93cc26c20709_11 f = .opposed ↔ Opposed check_93cc26c20709_11 f :=
  opposed_iff _ _
example : probes check_93cc26c20709_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《平顶山市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e94d900544
原文节选
第十二条（节选）　城市公共汽车客运线路、站点和首末班运营时间调整的，城市公共汽车客运经营者应当及时对站牌内容进行调整。
条件义务
-/
def check_010104d99d63_12 : Clause := .duty "城市公共汽车客运线路、站点和首末班运营时间调整的" "城市公共汽车客运经营者" "及时对站牌内容进行调整"
theorem rule_010104d99d63_12 (f : Key → Fact) :
    evaluate check_010104d99d63_12 f = .opposed ↔ Opposed check_010104d99d63_12 f :=
  opposed_iff _ _
example : probes check_010104d99d63_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《平顶山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bef5cec187d
原文节选
第十三条（节选）　需要移动位置、扩大面积、延长时间的，应当提前办理变更审批手续。
条件义务
-/
def check_f98936faa82b_13 : Clause := .duty "需要移动位置、扩大面积、延长时间的" "" "提前办理变更审批手续"
theorem rule_f98936faa82b_13 (f : Key → Fact) :
    evaluate check_f98936faa82b_13 f = .opposed ↔ Opposed check_f98936faa82b_13 f :=
  opposed_iff _ _
example : probes check_f98936faa82b_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《平顶山市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bf266ef3baf
原文节选
第七条（节选）　确需改变的，应当按照原批准程序重新审批和备案。
条件义务
-/
def check_64d87ce544c6_7 : Clause := .duty "确需改变的" "" "按照原批准程序重新审批和备案"
theorem rule_64d87ce544c6_7 (f : Key → Fact) :
    evaluate check_64d87ce544c6_7 f = .opposed ↔ Opposed check_64d87ce544c6_7 f :=
  opposed_iff _ _
example : probes check_64d87ce544c6_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《平顶山市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bf266ef3baf
原文节选
第九条（节选）　因调整城市绿线减少绿化规划用地的，应当在控制性详细规划内就近落实补足相同等级、面积的绿化规划用地。
条件义务
-/
def check_64d87ce544c6_9 : Clause := .duty "因调整城市绿线减少绿化规划用地的" "" "在控制性详细规划内就近落实补足相同等级、面积的绿化规划用地"
theorem rule_64d87ce544c6_9 (f : Key → Fact) :
    evaluate check_64d87ce544c6_9 f = .opposed ↔ Opposed check_64d87ce544c6_9 f :=
  opposed_iff _ _
example : probes check_64d87ce544c6_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《平顶山市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bf266ef3baf
原文节选
第二十八条（节选）　准予占用的，申请人应当签订绿地恢复承诺书。
条件义务
-/
def check_64d87ce544c6_28 : Clause := .duty "准予占用的" "申请人" "签订绿地恢复承诺书"
theorem rule_64d87ce544c6_28 (f : Key → Fact) :
    evaluate check_64d87ce544c6_28 f = .opposed ↔ Opposed check_64d87ce544c6_28 f :=
  opposed_iff _ _
example : probes check_64d87ce544c6_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《平顶山市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bf266ef3baf
原文节选
第三十二条（节选）　因交通、生产等事故损坏花草树木和绿化设施的，应当恢复原状或者依法赔偿损失。
条件义务
-/
def check_64d87ce544c6_32 : Clause := .duty "因交通、生产等事故损坏花草树木和绿化设施的" "" "恢复原状或者依法赔偿损失"
theorem rule_64d87ce544c6_32 (f : Key → Fact) :
    evaluate check_64d87ce544c6_32 f = .opposed ↔ Opposed check_64d87ce544c6_32 f :=
  opposed_iff _ _
example : probes check_64d87ce544c6_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《平顶山市建设工地扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b89881f465e
原文节选
第七条（节选）　举报线索经查证属实的，受理部门应当按照有关规定对举报人给予奖励。
条件义务
-/
def check_a44181cdb2bd_7 : Clause := .duty "举报线索经查证属实的" "受理部门" "按照有关规定对举报人给予奖励"
theorem rule_a44181cdb2bd_7 (f : Key → Fact) :
    evaluate check_a44181cdb2bd_7 f = .opposed ↔ Opposed check_a44181cdb2bd_7 f :=
  opposed_iff _ _
example : probes check_a44181cdb2bd_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《平顶山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bf46a8a4a1c
原文节选
第二十二条（节选）　见义勇为人员及其亲属因其见义勇为产生纠纷请求法律援助的，法律援助机构应当依法及时予以援助。
条件义务
-/
def check_050614f793e3_22 : Clause := .duty "见义勇为人员及其亲属因其见义勇为产生纠纷请求法律援助的" "法律援助机构" "依法及时予以援助"
theorem rule_050614f793e3_22 (f : Key → Fact) :
    evaluate check_050614f793e3_22 f = .opposed ↔ Opposed check_050614f793e3_22 f :=
  opposed_iff _ _
example : probes check_050614f793e3_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《平顶山市河道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06be8661f1836
原文节选
第二十条（节选）　市、县（市、区）水行政主管部门应当根据公布的河道管理范围埋设界桩，并设立河道管理范围标示牌。
并列义务
-/
def check_64c74ade5b74_20 : Clause := .both "市、县（市、区）水行政主管部门" "根据公布的河道管理范围埋设界桩" "设立河道管理范围标示牌"
theorem rule_64c74ade5b74_20 (f : Key → Fact) :
    evaluate check_64c74ade5b74_20 f = .opposed ↔ Opposed check_64c74ade5b74_20 f :=
  opposed_iff _ _
example : probes check_64c74ade5b74_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《平顶山市河道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06be8661f1836
原文节选
第二十八条（节选）　因工程建设设置施工围堰或者临时设置阻水设施的，应当及时清理现场并恢复河道原状。
条件义务
-/
def check_64c74ade5b74_28 : Clause := .duty "因工程建设设置施工围堰或者临时设置阻水设施的" "" "及时清理现场并恢复河道原状"
theorem rule_64c74ade5b74_28 (f : Key → Fact) :
    evaluate check_64c74ade5b74_28 f = .opposed ↔ Opposed check_64c74ade5b74_28 f :=
  opposed_iff _ _
example : probes check_64c74ade5b74_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《平顶山市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bec9e1249c1
原文节选
第九条（节选）　取水总量已经达到取水许可总量控制指标的，水行政主管部门不得批准新增取水。
条件禁止
-/
def check_e66fd5f03f7b_9 : Clause := .ban "取水总量已经达到取水许可总量控制指标的" "水行政主管部门" "批准新增取水"
theorem rule_e66fd5f03f7b_9 (f : Key → Fact) :
    evaluate check_e66fd5f03f7b_9 f = .opposed ↔ Opposed check_e66fd5f03f7b_9 f :=
  opposed_iff _ _
example : probes check_e66fd5f03f7b_9 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
