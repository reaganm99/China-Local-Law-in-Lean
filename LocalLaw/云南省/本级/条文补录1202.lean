import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《云南省程海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13459d1d47fae
原文节选
第二十九条（节选）　丽江市人民政府生态环境、水文、林草等部门应当会同永胜县人民政府建立健全程海流域环境、水文、气象、湿地等监测预警体系，
会同办理
-/
def check_aa0082819e1f_29 : Rule := ⟨.joint, "丽江市人民政府生态环境、水文、林草等部门", "会同永胜县人民政府", "建立健全程海流域环境、水文、气象、湿地等监测预警体系"⟩
theorem rule_aa0082819e1f_29 (e : Evidence) :
    review check_aa0082819e1f_29 e = .complete ↔ fulfilled check_aa0082819e1f_29 e :=
  complete_iff check_aa0082819e1f_29 e
example : tests check_aa0082819e1f_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省程海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13459d1d47fae
原文节选
第四十条（节选）　因突发事件造成程海水体污染或者危及程海水利设施安全的，永胜县人民政府应当立即启动应急预案，
立即办理
-/
def check_aa0082819e1f_40 : Rule := ⟨.time, "因突发事件造成程海水体污染或者危及程海水利设施安全的，永胜县人民政府", "立即", "启动应急预案"⟩
theorem rule_aa0082819e1f_40 (e : Evidence) :
    review check_aa0082819e1f_40 e = .complete ↔ fulfilled check_aa0082819e1f_40 e :=
  complete_iff check_aa0082819e1f_40 e
example : tests check_aa0082819e1f_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec58e10a317c7
原文节选
第三十一条（节选）　县级以上红十字会应当每年向社会公开经审计的捐赠财产收支和使用情况报告、募捐情况和项目实施情况。
逐年办理
-/
def check_73c3d006b287_31 : Rule := ⟨.period, "县级以上红十字会", "每年", "向社会公开经审计的捐赠财产收支和使用情况报告、募捐情况和项目实施情况"⟩
theorem rule_73c3d006b287_31 (e : Evidence) :
    review check_73c3d006b287_31 e = .complete ↔ fulfilled check_73c3d006b287_31 e :=
  complete_iff check_73c3d006b287_31 e
example : tests check_73c3d006b287_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省纳西族东巴文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162ef1a6c3240
原文节选
第十六条（节选）　文化和旅游行政部门应当根据文物保护法相关规定进行处理。
依指定依据办理
-/
def check_74fbb3b67dc7_16 : Rule := ⟨.basis, "文化和旅游行政部门", "根据文物保护法相关规定", "进行处理"⟩
theorem rule_74fbb3b67dc7_16 (e : Evidence) :
    review check_74fbb3b67dc7_16 e = .complete ↔ fulfilled check_74fbb3b67dc7_16 e :=
  complete_iff check_74fbb3b67dc7_16 e
example : tests check_74fbb3b67dc7_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016a0b99ad857086
原文节选
第五十一条（节选）　接到投诉、举报的部门应当及时核实情况并依法处理。
及时办理
-/
def check_7f478852bd49_51 : Rule := ⟨.time, "接到投诉、举报的部门", "及时", "核实情况并依法处理"⟩
theorem rule_7f478852bd49_51 (e : Evidence) :
    review check_7f478852bd49_51 e = .complete ↔ fulfilled check_7f478852bd49_51 e :=
  complete_iff check_7f478852bd49_51 e
example : tests check_7f478852bd49_51 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01d35607d331c
原文节选
第十条（节选）　对在赤水河流域保护工作中做出突出贡献的单位和个人，县级以上人民政府及其有关部门应当按照国家和省有关规定予以表彰和奖励。
依指定依据办理
-/
def check_b8ffb56a6d1d_10 : Rule := ⟨.basis, "对在赤水河流域保护工作中做出突出贡献的单位和个人，县级以上人民政府及其有关部门", "按照国家和省有关规定", "予以表彰和奖励"⟩
theorem rule_b8ffb56a6d1d_10 (e : Evidence) :
    review check_b8ffb56a6d1d_10 e = .complete ↔ fulfilled check_b8ffb56a6d1d_10 e :=
  complete_iff check_b8ffb56a6d1d_10 e
example : tests check_b8ffb56a6d1d_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文节选
第六十七条（节选）　当事人发生交通事故后逃逸，知情的随车人、单位负责人、车辆所有人、管理人或者车辆修理、车辆零部件销售单位以及其他知情人，应当立即报告公安机关交通管理部门。
立即办理
-/
def check_3448b42a8954_67 : Rule := ⟨.time, "当事人发生交通事故后逃逸，知情的随车人、单位负责人、车辆所有人、管理人或者车辆修理、车辆零部件销售单位以及其他知情人，", "立即", "报告公安机关交通管理部门"⟩
theorem rule_3448b42a8954_67 (e : Evidence) :
    review check_3448b42a8954_67 e = .complete ↔ fulfilled check_3448b42a8954_67 e :=
  complete_iff check_3448b42a8954_67 e
example : tests check_3448b42a8954_67 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文节选
第七十条（节选）　对道路交通安全违法行为，应当及时纠正或者依法予以处罚；
及时办理
-/
def check_3448b42a8954_70 : Rule := ⟨.time, "对道路交通安全违法行为，", "及时", "纠正或者依法予以处罚"⟩
theorem rule_3448b42a8954_70 (e : Evidence) :
    review check_3448b42a8954_70 e = .complete ↔ fulfilled check_3448b42a8954_70 e :=
  complete_iff check_3448b42a8954_70 e
example : tests check_3448b42a8954_70 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a2164c6df7
原文节选
第十三条（节选）　省道路运输管理机构应当定期将从事道路运输的经营者的经营行为、服务质量、安全生产等方面的考核结果向社会公布。
周期办理
-/
def check_6110da471c08_13 : Rule := ⟨.period, "省道路运输管理机构", "定期", "将从事道路运输的经营者的经营行为、服务质量、安全生产等方面的考核结果向社会公布"⟩
theorem rule_6110da471c08_13 (e : Evidence) :
    review check_6110da471c08_13 e = .complete ↔ fulfilled check_6110da471c08_13 e :=
  complete_iff check_6110da471c08_13 e
example : tests check_6110da471c08_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省重点高原湖泊入湖河道保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13810ff7f0a55
原文节选
第十条（节选）　入湖河道所在地各级人民政府及有关部门应当向社会公布举报方式，
社会公开
-/
def check_4579c6346962_10 : Rule := ⟨.publicNotice, "入湖河道所在地各级人民政府及有关部门", "向社会", "公布举报方式"⟩
theorem rule_4579c6346962_10 (e : Evidence) :
    review check_4579c6346962_10 e = .complete ↔ fulfilled check_4579c6346962_10 e :=
  complete_iff check_4579c6346962_10 e
example : tests check_4579c6346962_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fb5eaa36f2e53
原文节选
第七条（节选）　接到举报和控告的有关部门应当及时依法处理。
及时办理
-/
def check_e51433ff7a1e_7 : Rule := ⟨.time, "接到举报和控告的有关部门", "及时", "依法处理"⟩
theorem rule_e51433ff7a1e_7 (e : Evidence) :
    review check_e51433ff7a1e_7 e = .complete ↔ fulfilled check_e51433ff7a1e_7 e :=
  complete_iff check_e51433ff7a1e_7 e
example : tests check_e51433ff7a1e_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929407d9783a5d
原文节选
第十四条（节选）　水库、矿山、石油化工、特大型桥梁和超高层建筑等重大建设工程，建设单位应当按照国家和省的有关规定建设专用地震监测台网或者强震动监测设施，
依指定依据办理
-/
def check_d4cbab675a47_14 : Rule := ⟨.basis, "水库、矿山、石油化工、特大型桥梁和超高层建筑等重大建设工程，建设单位", "按照国家和省的有关规定", "建设专用地震监测台网或者强震动监测设施"⟩
theorem rule_d4cbab675a47_14 (e : Evidence) :
    review check_d4cbab675a47_14 e = .complete ↔ fulfilled check_d4cbab675a47_14 e :=
  complete_iff check_d4cbab675a47_14 e
example : tests check_d4cbab675a47_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929407d9783a5d
原文节选
第二十条（节选）　观测到可能与地震有关的异常现象的单位和个人，应当及时向所在地的地震工作主管部门或者乡（镇）人民政府、村（居）民委员会报告；
及时办理
-/
def check_d4cbab675a47_20 : Rule := ⟨.time, "观测到可能与地震有关的异常现象的单位和个人，", "及时", "向所在地的地震工作主管部门或者乡（镇）人民政府、村（居）民委员会报告"⟩
theorem rule_d4cbab675a47_20 (e : Evidence) :
    review check_d4cbab675a47_20 e = .complete ↔ fulfilled check_d4cbab675a47_20 e :=
  complete_iff check_d4cbab675a47_20 e
example : tests check_d4cbab675a47_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929407d9783a5d
原文节选
第三十五条（节选）　地震重点监视防御区的各级抗震救灾指挥机构应当每年组织开展地震应急救援演练；
逐年办理
-/
def check_d4cbab675a47_35 : Rule := ⟨.period, "地震重点监视防御区的各级抗震救灾指挥机构", "每年", "组织开展地震应急救援演练"⟩
theorem rule_d4cbab675a47_35 (e : Evidence) :
    review check_d4cbab675a47_35 e = .complete ↔ fulfilled check_d4cbab675a47_35 e :=
  complete_iff check_d4cbab675a47_35 e
example : tests check_d4cbab675a47_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省阳宗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380c6af42733
原文节选
第二十八条（节选）　船舶造成污染事故的，应当及时采取补救措施，
及时办理
-/
def check_a6c1c93fcfac_28 : Rule := ⟨.time, "船舶造成污染事故的，", "及时", "采取补救措施"⟩
theorem rule_a6c1c93fcfac_28 (e : Evidence) :
    review check_a6c1c93fcfac_28 e = .complete ↔ fulfilled check_a6c1c93fcfac_28 e :=
  complete_iff check_a6c1c93fcfac_28 e
example : tests check_a6c1c93fcfac_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262bd9dc5332d
原文节选
第二十条（节选）　学校发现有组织犯罪侵害未成年学生人身和财产安全、危害校园及周边秩序、在学生中发展成员的，或者学生参加有组织犯罪活动的，应当及时采取防范和制止措施，
及时办理
-/
def check_ad2cf94bfbcd_20 : Rule := ⟨.time, "学校发现有组织犯罪侵害未成年学生人身和财产安全、危害校园及周边秩序、在学生中发展成员的，或者学生参加有组织犯罪活动的，", "及时", "采取防范和制止措施"⟩
theorem rule_ad2cf94bfbcd_20 (e : Evidence) :
    review check_ad2cf94bfbcd_20 e = .complete ↔ fulfilled check_ad2cf94bfbcd_20 e :=
  complete_iff check_ad2cf94bfbcd_20 e
example : tests check_ad2cf94bfbcd_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
