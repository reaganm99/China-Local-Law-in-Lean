import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《南通市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a21adc37ccb
原文节选
第二十条（节选）　建筑垃圾运输车辆（船舶）不得在依法设置的建筑垃圾贮存、利用、处置场所和批准的地点以外倾倒建筑垃圾。
直接禁止行为
-/
def check_3024b1473153_20 : Rule := ⟨.direct, "建筑垃圾运输车辆（船舶）", "", "在依法设置的建筑垃圾贮存、利用、处置场所和批准的地点以外倾倒建筑垃圾"⟩
theorem rule_3024b1473153_20 (e : Evidence) :
    review check_3024b1473153_20 e = .conflict ↔ conflictFacts check_3024b1473153_20 e :=
  conflict_iff check_3024b1473153_20 e
example : tests check_3024b1473153_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南通市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a21adc37ccb
原文节选
第三十四条（节选）　禁止涂改、倒卖、出租、出借或者以其他形式非法转让建筑垃圾处置核准文件。
直接禁止行为
-/
def check_3024b1473153_34 : Rule := ⟨.direct, "", "", "涂改、倒卖、出租、出借或者以其他形式非法转让建筑垃圾处置核准文件"⟩
theorem rule_3024b1473153_34 (e : Evidence) :
    review check_3024b1473153_34 e = .conflict ↔ conflictFacts check_3024b1473153_34 e :=
  conflict_iff check_3024b1473153_34 e
example : tests check_3024b1473153_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南通市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858512fb281211
原文节选
第十八条（节选）　鉴定单位及其鉴定人员对出具的鉴定报告的真实性和准确性负责，不得出具虚假的鉴定报告。
直接禁止行为
-/
def check_e2a012d66b7d_18 : Rule := ⟨.direct, "鉴定单位及其鉴定人员对出具的鉴定报告的真实性和准确性负责，", "", "出具虚假的鉴定报告"⟩
theorem rule_e2a012d66b7d_18 (e : Evidence) :
    review check_e2a012d66b7d_18 e = .conflict ↔ conflictFacts check_e2a012d66b7d_18 e :=
  conflict_iff check_e2a012d66b7d_18 e
example : tests check_e2a012d66b7d_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南通市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843621d10e1acd
原文节选
第三十七条（节选）　依法建设并已投入使用的公共停车场、专用停车场，不得擅自停止使用或者改变用途。
擅自行为限制
-/
def check_ce0b4a0c23b1_37 : Rule := ⟨.unilateral, "依法建设并已投入使用的公共停车场、专用停车场，", "擅自", "停止使用或者改变用途"⟩
theorem rule_ce0b4a0c23b1_37 (e : Evidence) :
    review check_ce0b4a0c23b1_37 e = .conflict ↔ conflictFacts check_ce0b4a0c23b1_37 e :=
  conflict_iff check_ce0b4a0c23b1_37 e
example : tests check_ce0b4a0c23b1_37 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南通市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7346b0ef08ae
原文节选
第十六条（节选）　禁止在公共门厅、楼道、楼梯间等疏散通道、安全出口、消防车通道及其两侧影响通行的区域停放电动自行车或者为其充电。
直接禁止行为
-/
def check_499aab650e6e_16 : Rule := ⟨.direct, "", "", "在公共门厅、楼道、楼梯间等疏散通道、安全出口、消防车通道及其两侧影响通行的区域停放电动自行车或者为其充电"⟩
theorem rule_499aab650e6e_16 (e : Evidence) :
    review check_499aab650e6e_16 e = .conflict ↔ conflictFacts check_499aab650e6e_16 e :=
  conflict_iff check_499aab650e6e_16 e
example : tests check_499aab650e6e_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南通市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7346b0ef08ae
原文节选
第二十三条（节选）　禁止在地下或者半地下建筑物内、高层建筑内使用瓶装燃气。
直接禁止行为
-/
def check_499aab650e6e_23 : Rule := ⟨.direct, "", "", "在地下或者半地下建筑物内、高层建筑内使用瓶装燃气"⟩
theorem rule_499aab650e6e_23 (e : Evidence) :
    review check_499aab650e6e_23 e = .conflict ↔ conflictFacts check_499aab650e6e_23 e :=
  conflict_iff check_499aab650e6e_23 e
example : tests check_499aab650e6e_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南通市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7346b0ef08ae
原文节选
第二十四条（节选）　沿街门店、出租房、集体宿舍等不得设置妨碍灭火救援、人员逃生的防盗网（窗）、广告设施、店招标牌等障碍物。
直接禁止行为
-/
def check_499aab650e6e_24 : Rule := ⟨.direct, "沿街门店、出租房、集体宿舍等", "", "设置妨碍灭火救援、人员逃生的防盗网（窗）、广告设施、店招标牌等障碍物"⟩
theorem rule_499aab650e6e_24 (e : Evidence) :
    review check_499aab650e6e_24 e = .conflict ↔ conflictFacts check_499aab650e6e_24 e :=
  conflict_iff check_499aab650e6e_24 e
example : tests check_499aab650e6e_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南通市濠河风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d018193897dac1e02
原文节选
第三十五条（节选）　不得擅自在风景区内摆摊设点。
擅自行为限制
-/
def check_a3db6795d574_35 : Rule := ⟨.unilateral, "", "擅自", "在风景区内摆摊设点"⟩
theorem rule_a3db6795d574_35 (e : Evidence) :
    review check_a3db6795d574_35 e = .conflict ↔ conflictFacts check_a3db6795d574_35 e :=
  conflict_iff check_a3db6795d574_35 e
example : tests check_a3db6795d574_35 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江苏南通狼山国家森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401819398fbe90cf8
原文节选
第九条（节选）　森林公园生态保护红线内严禁不符合主体功能定位的各类开发建设活动。
直接禁止行为
-/
def check_8ff9306daebf_9 : Rule := ⟨.direct, "森林公园生态保护红线内", "", "不符合主体功能定位的各类开发建设活动"⟩
theorem rule_8ff9306daebf_9 (e : Evidence) :
    review check_8ff9306daebf_9 e = .conflict ↔ conflictFacts check_8ff9306daebf_9 e :=
  conflict_iff check_8ff9306daebf_9 e
example : tests check_8ff9306daebf_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
