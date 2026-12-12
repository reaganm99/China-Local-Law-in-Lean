import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《银川市中小学校幼儿园用地规划和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a2d7b28bc
原文节选
第十条（节选）　不得将预留的中小学校、幼儿园规划用地改作他用。
直接禁止行为
-/
def check_913ff38b5243_10 : Rule := ⟨.direct, "", "", "将预留的中小学校、幼儿园规划用地改作他用"⟩
theorem rule_913ff38b5243_10 (e : Evidence) :
    review check_913ff38b5243_10 e = .conflict ↔ conflictFacts check_913ff38b5243_10 e :=
  conflict_iff check_913ff38b5243_10 e
example : tests check_913ff38b5243_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《银川市中小学校幼儿园用地规划和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a2d7b28bc
原文节选
第十五条（节选）　中小学校、幼儿园现有用地内不得兴建教工家属住宅和与教学无关的建筑物、构筑物以及其他设施。
直接禁止行为
-/
def check_913ff38b5243_15 : Rule := ⟨.direct, "中小学校、幼儿园现有用地内", "", "兴建教工家属住宅和与教学无关的建筑物、构筑物以及其他设施"⟩
theorem rule_913ff38b5243_15 (e : Evidence) :
    review check_913ff38b5243_15 e = .conflict ↔ conflictFacts check_913ff38b5243_15 e :=
  conflict_iff check_913ff38b5243_15 e
example : tests check_913ff38b5243_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《银川市中小学校幼儿园用地规划和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a2d7b28bc
原文节选
第十六条（节选）　中小学校、幼儿园教学用房在正常教学时间内，不得出租、出借。
直接禁止行为
-/
def check_913ff38b5243_16 : Rule := ⟨.direct, "中小学校、幼儿园教学用房在正常教学时间内，", "", "出租、出借"⟩
theorem rule_913ff38b5243_16 (e : Evidence) :
    review check_913ff38b5243_16 e = .conflict ↔ conflictFacts check_913ff38b5243_16 e :=
  conflict_iff check_913ff38b5243_16 e
example : tests check_913ff38b5243_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《银川市中小学校幼儿园用地规划和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a2d7b28bc
原文节选
第十七条（节选）　在中小学校、幼儿园周围一百米范围内，禁止建设医院（诊所）、集贸市场、停车场和垃圾转运站等产生噪声、有毒有害物的设施。
直接禁止行为
-/
def check_913ff38b5243_17 : Rule := ⟨.direct, "在中小学校、幼儿园周围一百米范围内，", "", "建设医院（诊所）、集贸市场、停车场和垃圾转运站等产生噪声、有毒有害物的设施"⟩
theorem rule_913ff38b5243_17 (e : Evidence) :
    review check_913ff38b5243_17 e = .conflict ↔ conflictFacts check_913ff38b5243_17 e :=
  conflict_iff check_913ff38b5243_17 e
example : tests check_913ff38b5243_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《银川市促进非公有制经济发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821f01963c5
原文节选
第九条（节选）　禁止以非法拘禁或者其他非法限制非公有制经济组织经营者人身自由的方式解决经济纠纷。
直接禁止行为
-/
def check_00995239f6f3_9 : Rule := ⟨.direct, "", "", "以非法拘禁或者其他非法限制非公有制经济组织经营者人身自由的方式解决经济纠纷"⟩
theorem rule_00995239f6f3_9 (e : Evidence) :
    review check_00995239f6f3_9 e = .conflict ↔ conflictFacts check_00995239f6f3_9 e :=
  conflict_iff check_00995239f6f3_9 e
example : tests check_00995239f6f3_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《银川市促进非公有制经济发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821f01963c5
原文节选
第十一条（节选）　非公有制经济组织在核准登记的经营范围内依法享有自主经营权，任何单位或者个人不得非法干预。
直接禁止行为
-/
def check_00995239f6f3_11 : Rule := ⟨.direct, "非公有制经济组织在核准登记的经营范围内依法享有自主经营权，任何单位或者个人", "", "非法干预"⟩
theorem rule_00995239f6f3_11 (e : Evidence) :
    review check_00995239f6f3_11 e = .conflict ↔ conflictFacts check_00995239f6f3_11 e :=
  conflict_iff check_00995239f6f3_11 e
example : tests check_00995239f6f3_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《银川市促进非公有制经济发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821f01963c5
原文节选
第三十二条（节选）　本市中、小学校和幼儿园吸收外地非公有制经济组织经营者及外地非公有制经济组织从业人员的子女入学、入托，不得擅自提高收费标准和增设收费项目。
擅自行为限制
-/
def check_00995239f6f3_32 : Rule := ⟨.unilateral, "本市中、小学校和幼儿园吸收外地非公有制经济组织经营者及外地非公有制经济组织从业人员的子女入学、入托，", "擅自", "提高收费标准和增设收费项目"⟩
theorem rule_00995239f6f3_32 (e : Evidence) :
    review check_00995239f6f3_32 e = .conflict ↔ conflictFacts check_00995239f6f3_32 e :=
  conflict_iff check_00995239f6f3_32 e
example : tests check_00995239f6f3_32 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《银川市促进非公有制经济发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821f01963c5
原文节选
第三十六条（节选）　禁止行政管理部门和事业组织强制非公有制经济组织购买指定商品或接受指定服务。
直接禁止行为
-/
def check_00995239f6f3_36 : Rule := ⟨.direct, "", "", "行政管理部门和事业组织强制非公有制经济组织购买指定商品或接受指定服务"⟩
theorem rule_00995239f6f3_36 (e : Evidence) :
    review check_00995239f6f3_36 e = .conflict ↔ conflictFacts check_00995239f6f3_36 e :=
  conflict_iff check_00995239f6f3_36 e
example : tests check_00995239f6f3_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《银川市停车场规划建设和车辆停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3b36f616b18
原文节选
第十六条（节选）　建设单位和施工单位不得擅自变更停车场的设计方案。
擅自行为限制
-/
def check_ed070bb04c60_16 : Rule := ⟨.unilateral, "建设单位和施工单位", "擅自", "变更停车场的设计方案"⟩
theorem rule_ed070bb04c60_16 (e : Evidence) :
    review check_ed070bb04c60_16 e = .conflict ↔ conflictFacts check_ed070bb04c60_16 e :=
  conflict_iff check_ed070bb04c60_16 e
example : tests check_ed070bb04c60_16 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《银川市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c746d70c408eb
原文节选
第四十二条（节选）　对于依法举办的群众体育比赛等全民健身活动，任何组织或者个人不得非法设置审批和收取审批费用。
直接禁止行为
-/
def check_4e84499d2e10_42 : Rule := ⟨.direct, "对于依法举办的群众体育比赛等全民健身活动，任何组织或者个人", "", "非法设置审批和收取审批费用"⟩
theorem rule_4e84499d2e10_42 (e : Evidence) :
    review check_4e84499d2e10_42 e = .conflict ↔ conflictFacts check_4e84499d2e10_42 e :=
  conflict_iff check_4e84499d2e10_42 e
example : tests check_4e84499d2e10_42 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《银川市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825d79b6846
原文节选
第八条（节选）　本市行政区域内，禁止设置烟草广告（含隐性烟草广告）。
直接禁止行为
-/
def check_ba9a56074b51_8 : Rule := ⟨.direct, "本市行政区域内，", "", "设置烟草广告（含隐性烟草广告）"⟩
theorem rule_ba9a56074b51_8 (e : Evidence) :
    review check_ba9a56074b51_8 e = .conflict ↔ conflictFacts check_ba9a56074b51_8 e :=
  conflict_iff check_ba9a56074b51_8 e
example : tests check_ba9a56074b51_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《银川市公共安全监控报警系统管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd0f56150
原文节选
第九条（节选）　禁止在旅馆客房、宿舍、公共浴室、更衣室、卫生间等涉及个人隐私的场所和区域安装视频监控设备。
直接禁止行为
-/
def check_e87cadd6622b_9 : Rule := ⟨.direct, "", "", "在旅馆客房、宿舍、公共浴室、更衣室、卫生间等涉及个人隐私的场所和区域安装视频监控设备"⟩
theorem rule_e87cadd6622b_9 (e : Evidence) :
    review check_e87cadd6622b_9 e = .conflict ↔ conflictFacts check_e87cadd6622b_9 e :=
  conflict_iff check_e87cadd6622b_9 e
example : tests check_e87cadd6622b_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《银川市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825de06684e
原文节选
第十七条（节选）　禁止在公园内设置私人会所、高档餐厅、宾馆以及其他不符合要求的场所。
直接禁止行为
-/
def check_136b1c01fea5_17 : Rule := ⟨.direct, "", "", "在公园内设置私人会所、高档餐厅、宾馆以及其他不符合要求的场所"⟩
theorem rule_136b1c01fea5_17 (e : Evidence) :
    review check_136b1c01fea5_17 e = .conflict ↔ conflictFacts check_136b1c01fea5_17 e :=
  conflict_iff check_136b1c01fea5_17 e
example : tests check_136b1c01fea5_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《银川市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825de06684e
原文节选
第十九条（节选）　历史文化名园内禁止设置大型游乐设施。
直接禁止行为
-/
def check_136b1c01fea5_19 : Rule := ⟨.direct, "历史文化名园内", "", "设置大型游乐设施"⟩
theorem rule_136b1c01fea5_19 (e : Evidence) :
    review check_136b1c01fea5_19 e = .conflict ↔ conflictFacts check_136b1c01fea5_19 e :=
  conflict_iff check_136b1c01fea5_19 e
example : tests check_136b1c01fea5_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《银川市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df017236bb6c40101d
原文节选
第二十九条（节选）　禁止在住宅楼内、办公楼内从事犬类养殖、销售活动。
直接禁止行为
-/
def check_16373920787c_29 : Rule := ⟨.direct, "", "", "在住宅楼内、办公楼内从事犬类养殖、销售活动"⟩
theorem rule_16373920787c_29 (e : Evidence) :
    review check_16373920787c_29 e = .conflict ↔ conflictFacts check_16373920787c_29 e :=
  conflict_iff check_16373920787c_29 e
example : tests check_16373920787c_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《银川市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037c251812d4a
原文节选
第十四条（节选）　禁止任何单位和个人生产、进口或者销售不符合噪声限值的产品。
直接禁止行为
-/
def check_7ce56fcc2d7c_14 : Rule := ⟨.direct, "", "", "任何单位和个人生产、进口或者销售不符合噪声限值的产品"⟩
theorem rule_7ce56fcc2d7c_14 (e : Evidence) :
    review check_7ce56fcc2d7c_14 e = .conflict ↔ conflictFacts check_7ce56fcc2d7c_14 e :=
  conflict_iff check_7ce56fcc2d7c_14 e
example : tests check_7ce56fcc2d7c_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《银川市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037c251812d4a
原文节选
第三十七条（节选）　在商业经营活动和营业性文化娱乐活动中，禁止使用高音广播喇叭或者采用其他持续反复发出高噪声的方法进行广告宣传。
直接禁止行为
-/
def check_7ce56fcc2d7c_37 : Rule := ⟨.direct, "在商业经营活动和营业性文化娱乐活动中，", "", "使用高音广播喇叭或者采用其他持续反复发出高噪声的方法进行广告宣传"⟩
theorem rule_7ce56fcc2d7c_37 (e : Evidence) :
    review check_7ce56fcc2d7c_37 e = .conflict ↔ conflictFacts check_7ce56fcc2d7c_37 e :=
  conflict_iff check_7ce56fcc2d7c_37 e
example : tests check_7ce56fcc2d7c_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《银川市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6e2ef3426f2c
原文节选
第十七条（节选）　自然资源主管部门对城市、镇、乡和村庄规划区内的各项建设实行规划许可制度，自然资源主管部门不得在城乡规划确定的建设用地范围以外作出规划许可。
直接禁止行为
-/
def check_1b8f1ea5abd0_17 : Rule := ⟨.direct, "自然资源主管部门对城市、镇、乡和村庄规划区内的各项建设实行规划许可制度，自然资源主管部门", "", "在城乡规划确定的建设用地范围以外作出规划许可"⟩
theorem rule_1b8f1ea5abd0_17 (e : Evidence) :
    review check_1b8f1ea5abd0_17 e = .conflict ↔ conflictFacts check_1b8f1ea5abd0_17 e :=
  conflict_iff check_1b8f1ea5abd0_17 e
example : tests check_1b8f1ea5abd0_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《银川市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d7339cb1354c
原文节选
第十六条（节选）　禁止产生或者使用有毒有害物质的单位将其生产用水管网系统与城市公共供水管网系统直接连接。
直接禁止行为
-/
def check_148f56f02fb0_16 : Rule := ⟨.direct, "", "", "产生或者使用有毒有害物质的单位将其生产用水管网系统与城市公共供水管网系统直接连接"⟩
theorem rule_148f56f02fb0_16 (e : Evidence) :
    review check_148f56f02fb0_16 e = .conflict ↔ conflictFacts check_148f56f02fb0_16 e :=
  conflict_iff check_148f56f02fb0_16 e
example : tests check_148f56f02fb0_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《银川市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d7339cb1354c
原文节选
第三十三条（节选）　城市规划区内公共供水管网能力达到的范围内，不得擅自开凿自备水源井。
擅自行为限制
-/
def check_148f56f02fb0_33 : Rule := ⟨.unilateral, "城市规划区内公共供水管网能力达到的范围内，", "擅自", "开凿自备水源井"⟩
theorem rule_148f56f02fb0_33 (e : Evidence) :
    review check_148f56f02fb0_33 e = .conflict ↔ conflictFacts check_148f56f02fb0_33 e :=
  conflict_iff check_148f56f02fb0_33 e
example : tests check_148f56f02fb0_33 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《银川市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d7339cb1354c
原文节选
第五十条（节选）　禁止将再生水管道、水箱等与自来水管道、水箱等连接。
直接禁止行为
-/
def check_148f56f02fb0_50 : Rule := ⟨.direct, "", "", "将再生水管道、水箱等与自来水管道、水箱等连接"⟩
theorem rule_148f56f02fb0_50 (e : Evidence) :
    review check_148f56f02fb0_50 e = .conflict ↔ conflictFacts check_148f56f02fb0_50 e :=
  conflict_iff check_148f56f02fb0_50 e
example : tests check_148f56f02fb0_50 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《银川市城市供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101638fe39e3b3ae3
原文节选
第六条（节选）　建设单位不得擅自变更规划确定的供热方式。
擅自行为限制
-/
def check_7643bc850a98_6 : Rule := ⟨.unilateral, "建设单位", "擅自", "变更规划确定的供热方式"⟩
theorem rule_7643bc850a98_6 (e : Evidence) :
    review check_7643bc850a98_6 e = .conflict ↔ conflictFacts check_7643bc850a98_6 e :=
  conflict_iff check_7643bc850a98_6 e
example : tests check_7643bc850a98_6 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《银川市城市供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101638fe39e3b3ae3
原文节选
第二十二条（节选）　热用户在装饰装修房屋时不得影响供热效果或妨碍正常的维修养护。
直接禁止行为
-/
def check_7643bc850a98_22 : Rule := ⟨.direct, "热用户在装饰装修房屋时", "", "影响供热效果或妨碍正常的维修养护"⟩
theorem rule_7643bc850a98_22 (e : Evidence) :
    review check_7643bc850a98_22 e = .conflict ↔ conflictFacts check_7643bc850a98_22 e :=
  conflict_iff check_7643bc850a98_22 e
example : tests check_7643bc850a98_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《银川市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f90eb2282cc9
原文节选
第十二条（节选）　临街建筑物的阳台和窗外，不得堆放、吊挂有碍市容的物品。
直接禁止行为
-/
def check_0375b653bad7_12 : Rule := ⟨.direct, "临街建筑物的阳台和窗外，", "", "堆放、吊挂有碍市容的物品"⟩
theorem rule_0375b653bad7_12 (e : Evidence) :
    review check_0375b653bad7_12 e = .conflict ↔ conflictFacts check_0375b653bad7_12 e :=
  conflict_iff check_0375b653bad7_12 e
example : tests check_0375b653bad7_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《银川市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f90eb2282cc9
原文节选
第十六条（节选）　禁止在市容环境卫生行政主管部门划定的区域以外摆摊设点。
直接禁止行为
-/
def check_0375b653bad7_16 : Rule := ⟨.direct, "", "", "在市容环境卫生行政主管部门划定的区域以外摆摊设点"⟩
theorem rule_0375b653bad7_16 (e : Evidence) :
    review check_0375b653bad7_16 e = .conflict ↔ conflictFacts check_0375b653bad7_16 e :=
  conflict_iff check_0375b653bad7_16 e
example : tests check_0375b653bad7_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《银川市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15da5891a7749
原文节选
第十三条（节选）　禁止擅自移植城市树木。
擅自行为限制
-/
def check_9a474c6cf8a8_13 : Rule := ⟨.unilateral, "", "擅自", "移植城市树木"⟩
theorem rule_9a474c6cf8a8_13 (e : Evidence) :
    review check_9a474c6cf8a8_13 e = .conflict ↔ conflictFacts check_9a474c6cf8a8_13 e :=
  conflict_iff check_9a474c6cf8a8_13 e
example : tests check_9a474c6cf8a8_13 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《银川市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037e0822225a5
原文节选
第十六条（节选）　禁止在城市道路、桥梁、公共场地、公共绿地、水域、供排水设施、河道、沟道、公路两侧、农田水利设施或者其他非指定场地倾倒建筑垃圾。
直接禁止行为
-/
def check_254ddd4837d0_16 : Rule := ⟨.direct, "", "", "在城市道路、桥梁、公共场地、公共绿地、水域、供排水设施、河道、沟道、公路两侧、农田水利设施或者其他非指定场地倾倒建筑垃圾"⟩
theorem rule_254ddd4837d0_16 (e : Evidence) :
    review check_254ddd4837d0_16 e = .conflict ↔ conflictFacts check_254ddd4837d0_16 e :=
  conflict_iff check_254ddd4837d0_16 e
example : tests check_254ddd4837d0_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《银川市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037e0822225a5
原文节选
第二十四条（节选）　禁止涂改、倒卖、出租、出借或者以其他形式非法转让建筑垃圾处置证和建筑垃圾运输车辆专用牌。
直接禁止行为
-/
def check_254ddd4837d0_24 : Rule := ⟨.direct, "", "", "涂改、倒卖、出租、出借或者以其他形式非法转让建筑垃圾处置证和建筑垃圾运输车辆专用牌"⟩
theorem rule_254ddd4837d0_24 (e : Evidence) :
    review check_254ddd4837d0_24 e = .conflict ↔ conflictFacts check_254ddd4837d0_24 e :=
  conflict_iff check_254ddd4837d0_24 e
example : tests check_254ddd4837d0_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《银川市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037e0822225a5
原文节选
第二十七条（节选）　不得采用列入淘汰名录的技术、工艺和设备生产建筑垃圾综合利用产品。
直接禁止行为
-/
def check_254ddd4837d0_27 : Rule := ⟨.direct, "", "", "采用列入淘汰名录的技术、工艺和设备生产建筑垃圾综合利用产品"⟩
theorem rule_254ddd4837d0_27 (e : Evidence) :
    review check_254ddd4837d0_27 e = .conflict ↔ conflictFacts check_254ddd4837d0_27 e :=
  conflict_iff check_254ddd4837d0_27 e
example : tests check_254ddd4837d0_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《银川市户外广告设施设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef416f6ce27be
原文节选
第二十条（节选）　禁止在国家机关、文物保护单位、名胜风景点的建筑控制地带设置户外广告设施。
直接禁止行为
-/
def check_eb1a1ed4a351_20 : Rule := ⟨.direct, "", "", "在国家机关、文物保护单位、名胜风景点的建筑控制地带设置户外广告设施"⟩
theorem rule_eb1a1ed4a351_20 (e : Evidence) :
    review check_eb1a1ed4a351_20 e = .conflict ↔ conflictFacts check_eb1a1ed4a351_20 e :=
  conflict_iff check_eb1a1ed4a351_20 e
example : tests check_eb1a1ed4a351_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《银川市房地产经纪管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820f21b629c
原文节选
第十三条（节选）　房地产经纪机构及其从业人员未经委托人书面同意，不得将委托人的姓名、通讯方式、房屋资料等提供给其他经纪机构、从业人员。
须事先取得同意
-/
def check_8ceb8cde86d1_13 : Rule := ⟨.prior .consent, "房地产经纪机构及其从业人员未经委托人书面同意，", "未经委托人书面同意", "将委托人的姓名、通讯方式、房屋资料等提供给其他经纪机构、从业人员"⟩
theorem rule_8ceb8cde86d1_13 (e : Evidence) :
    review check_8ceb8cde86d1_13 e = .conflict ↔ conflictFacts check_8ceb8cde86d1_13 e :=
  conflict_iff check_8ceb8cde86d1_13 e
example : tests check_8ceb8cde86d1_13 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《银川市房地产经纪管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820f21b629c
原文节选
第十五条（节选）　房地产经纪从业人员不得同时在两个或者两个以上房地产经纪机构从业。
直接禁止行为
-/
def check_8ceb8cde86d1_15 : Rule := ⟨.direct, "房地产经纪从业人员", "", "同时在两个或者两个以上房地产经纪机构从业"⟩
theorem rule_8ceb8cde86d1_15 (e : Evidence) :
    review check_8ceb8cde86d1_15 e = .conflict ↔ conflictFacts check_8ceb8cde86d1_15 e :=
  conflict_iff check_8ceb8cde86d1_15 e
example : tests check_8ceb8cde86d1_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《银川市智慧城市建设促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816a76a574f
原文节选
第三十六条（节选）　公共服务企业办理公共服务卡，不得附加任何条件。
直接禁止行为
-/
def check_92b08fe211a7_36 : Rule := ⟨.direct, "公共服务企业办理公共服务卡，", "", "附加任何条件"⟩
theorem rule_92b08fe211a7_36 (e : Evidence) :
    review check_92b08fe211a7_36 e = .conflict ↔ conflictFacts check_92b08fe211a7_36 e :=
  conflict_iff check_92b08fe211a7_36 e
example : tests check_92b08fe211a7_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《银川市机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a037cb1c2a474b
原文节选
第七条（节选）　禁止生产、进口或者销售不符合机动车污染物排放标准的机动车。
直接禁止行为
-/
def check_ea280a278b33_7 : Rule := ⟨.direct, "", "", "生产、进口或者销售不符合机动车污染物排放标准的机动车"⟩
theorem rule_ea280a278b33_7 (e : Evidence) :
    review check_ea280a278b33_7 e = .conflict ↔ conflictFacts check_ea280a278b33_7 e :=
  conflict_iff check_ea280a278b33_7 e
example : tests check_ea280a278b33_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《银川市机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a037cb1c2a474b
原文节选
第八条（节选）　禁止销售不符合规定标准的车用燃料、清净剂及其他添加剂。
直接禁止行为
-/
def check_ea280a278b33_8 : Rule := ⟨.direct, "", "", "销售不符合规定标准的车用燃料、清净剂及其他添加剂"⟩
theorem rule_ea280a278b33_8 (e : Evidence) :
    review check_ea280a278b33_8 e = .conflict ↔ conflictFacts check_ea280a278b33_8 e :=
  conflict_iff check_ea280a278b33_8 e
example : tests check_ea280a278b33_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《银川市机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a037cb1c2a474b
原文节选
第九条（节选）　禁止机动车所有人以临时更换、篡改、屏蔽、伪造排放控制系统等弄虚作假的方式通过机动车排放检验。
直接禁止行为
-/
def check_ea280a278b33_9 : Rule := ⟨.direct, "", "", "机动车所有人以临时更换、篡改、屏蔽、伪造排放控制系统等弄虚作假的方式通过机动车排放检验"⟩
theorem rule_ea280a278b33_9 (e : Evidence) :
    review check_ea280a278b33_9 e = .conflict ↔ conflictFacts check_ea280a278b33_9 e :=
  conflict_iff check_ea280a278b33_9 e
example : tests check_ea280a278b33_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《银川市机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a037cb1c2a474b
原文节选
第十四条（节选）　检验和复检不得收取费用。
直接禁止行为
-/
def check_ea280a278b33_14 : Rule := ⟨.direct, "检验和复检", "", "收取费用"⟩
theorem rule_ea280a278b33_14 (e : Evidence) :
    review check_ea280a278b33_14 e = .conflict ↔ conflictFacts check_ea280a278b33_14 e :=
  conflict_iff check_ea280a278b33_14 e
example : tests check_ea280a278b33_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《银川市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037fc261826b3
原文节选
第十六条（节选）　禁止在饮用水水源一级保护区内新建、改建、扩建与供水设施和保护水源无关的建设项目；
直接禁止行为
-/
def check_7a952116babf_16 : Rule := ⟨.direct, "", "", "在饮用水水源一级保护区内新建、改建、扩建与供水设施和保护水源无关的建设项目"⟩
theorem rule_7a952116babf_16 (e : Evidence) :
    review check_7a952116babf_16 e = .conflict ↔ conflictFacts check_7a952116babf_16 e :=
  conflict_iff check_7a952116babf_16 e
example : tests check_7a952116babf_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《银川市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037fc261826b3
原文节选
第十八条（节选）　禁止在饮用水水源准保护区内新建、扩建对水体污染严重的建设项目；
直接禁止行为
-/
def check_7a952116babf_18 : Rule := ⟨.direct, "", "", "在饮用水水源准保护区内新建、扩建对水体污染严重的建设项目"⟩
theorem rule_7a952116babf_18 (e : Evidence) :
    review check_7a952116babf_18 e = .conflict ↔ conflictFacts check_7a952116babf_18 e :=
  conflict_iff check_7a952116babf_18 e
example : tests check_7a952116babf_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《银川市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037fc261826b3
原文节选
第十九条（节选）　禁止向河流、湖泊、水库、河道、沟道、渠道等水体排放、倾倒工业废渣、城镇垃圾或者其他废弃物。
直接禁止行为
-/
def check_7a952116babf_19 : Rule := ⟨.direct, "", "", "向河流、湖泊、水库、河道、沟道、渠道等水体排放、倾倒工业废渣、城镇垃圾或者其他废弃物"⟩
theorem rule_7a952116babf_19 (e : Evidence) :
    review check_7a952116babf_19 e = .conflict ↔ conflictFacts check_7a952116babf_19 e :=
  conflict_iff check_7a952116babf_19 e
example : tests check_7a952116babf_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《银川市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037fc261826b3
原文节选
第二十四条（节选）　在城乡公共供水管网覆盖范围内，禁止凿井取用地下水；
直接禁止行为
-/
def check_7a952116babf_24 : Rule := ⟨.direct, "在城乡公共供水管网覆盖范围内，", "", "凿井取用地下水"⟩
theorem rule_7a952116babf_24 (e : Evidence) :
    review check_7a952116babf_24 e = .conflict ↔ conflictFacts check_7a952116babf_24 e :=
  conflict_iff check_7a952116babf_24 e
example : tests check_7a952116babf_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《银川市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5ab01e0781
原文节选
第二十六条（节选）　禁止生产、销售国家明令淘汰的燃气燃烧器具。
直接禁止行为
-/
def check_874ad26f884a_26 : Rule := ⟨.direct, "", "", "生产、销售国家明令淘汰的燃气燃烧器具"⟩
theorem rule_874ad26f884a_26 (e : Evidence) :
    review check_874ad26f884a_26 e = .conflict ↔ conflictFacts check_874ad26f884a_26 e :=
  conflict_iff check_874ad26f884a_26 e
example : tests check_874ad26f884a_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《银川市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d731a668352a
原文节选
第三十八条（节选）　物业使用人在物业管理活动中的权利义务由业主与使用人约定，但不得违反法律、法规以及管理规约。
直接禁止行为
-/
def check_c722dd296872_38 : Rule := ⟨.direct, "物业使用人在物业管理活动中的权利义务由业主与使用人约定，但", "", "违反法律、法规以及管理规约"⟩
theorem rule_c722dd296872_38 (e : Evidence) :
    review check_c722dd296872_38 e = .conflict ↔ conflictFacts check_c722dd296872_38 e :=
  conflict_iff check_c722dd296872_38 e
example : tests check_c722dd296872_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《银川市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d731a668352a
原文节选
第六十二条（节选）　在物业管理区域内停放车辆，不得影响其他车辆和行人的正常通行。
直接禁止行为
-/
def check_c722dd296872_62 : Rule := ⟨.direct, "在物业管理区域内停放车辆，", "", "影响其他车辆和行人的正常通行"⟩
theorem rule_c722dd296872_62 (e : Evidence) :
    review check_c722dd296872_62 e = .conflict ↔ conflictFacts check_c722dd296872_62 e :=
  conflict_iff check_c722dd296872_62 e
example : tests check_c722dd296872_62 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《银川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a037de5aef4984
原文节选
第三十一条（节选）　禁止将已分类投放的生活垃圾混合收集、运输、处置。
直接禁止行为
-/
def check_2ca310dfe2c6_31 : Rule := ⟨.direct, "", "", "将已分类投放的生活垃圾混合收集、运输、处置"⟩
theorem rule_2ca310dfe2c6_31 (e : Evidence) :
    review check_2ca310dfe2c6_31 e = .conflict ↔ conflictFacts check_2ca310dfe2c6_31 e :=
  conflict_iff check_2ca310dfe2c6_31 e
example : tests check_2ca310dfe2c6_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《银川经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815dfd956a9
原文节选
第十五条（节选）　对不符合环境保护标准的企业和项目，开发区管委会不得批准进入。
直接禁止行为
-/
def check_d8d1d272783e_15 : Rule := ⟨.direct, "对不符合环境保护标准的企业和项目，开发区管委会", "", "批准进入"⟩
theorem rule_d8d1d272783e_15 (e : Evidence) :
    review check_d8d1d272783e_15 e = .conflict ↔ conflictFacts check_d8d1d272783e_15 e :=
  conflict_iff check_d8d1d272783e_15 e
example : tests check_d8d1d272783e_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
