import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《宁夏回族自治区供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eabbefbe81cb9
原文节选
第六条（节选）　任何单位和个人对危害供电设施、危及电网安全和违法使用电能的行为，有权向电力行政主管部门及有关部门举报。
并列主体的权利行使
-/
def check_83a6481c4672_6 : Rule :=
  ⟨"任何单位和个人对危害供电设施、危及电网安全和违法使用电能的行为，", [.unit, .individual], .right, "向电力行政主管部门及有关部门举报"⟩
theorem rule_83a6481c4672_6 (e : Evidence) :
    assess check_83a6481c4672_6 e = judge check_83a6481c4672_6.mode .yes ↔ e.applied check_83a6481c4672_6.context = .yes ∧
      (∃ c ∈ check_83a6481c4672_6.categories, e.identity c = .yes) ∧ e.observed check_83a6481c4672_6.action = .yes :=
  observed_iff check_83a6481c4672_6 e
example : tests check_83a6481c4672_6 =
    [.exercised, .exercised, .exercised, .otherCase, .unknown, .otherCase, .unknown, .notExercised, .unknown] := by rfl

/- 《宁夏回族自治区公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730d91e28f2645
原文节选
第十三条（节选）　任何单位和个人不得擅自占用、挖掘公路。
并列主体的禁止行为
-/
def check_1db3dfbe6d54_13 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .ban, "擅自占用、挖掘公路"⟩
theorem rule_1db3dfbe6d54_13 (e : Evidence) :
    assess check_1db3dfbe6d54_13 e = judge check_1db3dfbe6d54_13.mode .yes ↔ e.applied check_1db3dfbe6d54_13.context = .yes ∧
      (∃ c ∈ check_1db3dfbe6d54_13.categories, e.identity c = .yes) ∧ e.observed check_1db3dfbe6d54_13.action = .yes :=
  observed_iff check_1db3dfbe6d54_13 e
example : tests check_1db3dfbe6d54_13 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

/- 《宁夏回族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282932266c03
原文节选
第七条（节选）　任何单位和个人不得破坏、损坏或者非法占用农村公路、公路用地及公路附属设施。
并列主体的禁止行为
-/
def check_3fc55f51e8dd_7 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .ban, "破坏、损坏或者非法占用农村公路、公路用地及公路附属设施"⟩
theorem rule_3fc55f51e8dd_7 (e : Evidence) :
    assess check_3fc55f51e8dd_7 e = judge check_3fc55f51e8dd_7.mode .yes ↔ e.applied check_3fc55f51e8dd_7.context = .yes ∧
      (∃ c ∈ check_3fc55f51e8dd_7.categories, e.identity c = .yes) ∧ e.observed check_3fc55f51e8dd_7.action = .yes :=
  observed_iff check_3fc55f51e8dd_7 e
example : tests check_3fc55f51e8dd_7 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

/- 《宁夏回族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282932266c03
原文节选
第二十四条（节选）　其他单位和个人不得设置限高、限宽等设施。
并列主体的禁止行为
-/
def check_3fc55f51e8dd_24 : Rule :=
  ⟨"其他单位和个人", [.unit, .individual], .ban, "设置限高、限宽等设施"⟩
theorem rule_3fc55f51e8dd_24 (e : Evidence) :
    assess check_3fc55f51e8dd_24 e = judge check_3fc55f51e8dd_24.mode .yes ↔ e.applied check_3fc55f51e8dd_24.context = .yes ∧
      (∃ c ∈ check_3fc55f51e8dd_24.categories, e.identity c = .yes) ∧ e.observed check_3fc55f51e8dd_24.action = .yes :=
  observed_iff check_3fc55f51e8dd_24 e
example : tests check_3fc55f51e8dd_24 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

/- 《宁夏回族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bfdf061a7c
原文节选
第三十三条（节选）　任何单位和个人应当依法在指定地点将生活垃圾分类投放至相应的收集容器。
并列主体的行为义务
-/
def check_81eb94a0b204_33 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .duty, "依法在指定地点将生活垃圾分类投放至相应的收集容器"⟩
theorem rule_81eb94a0b204_33 (e : Evidence) :
    assess check_81eb94a0b204_33 e = judge check_81eb94a0b204_33.mode .yes ↔ e.applied check_81eb94a0b204_33.context = .yes ∧
      (∃ c ∈ check_81eb94a0b204_33.categories, e.identity c = .yes) ∧ e.observed check_81eb94a0b204_33.action = .yes :=
  observed_iff check_81eb94a0b204_33 e
example : tests check_81eb94a0b204_33 =
    [.complied, .complied, .complied, .otherCase, .unknown, .otherCase, .unknown, .missing, .unknown] := by rfl

/- 《宁夏回族自治区国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940711dd8226be
原文节选
第四条（节选）　任何单位和个人应当遵守经依法批准并公布的国土空间规划。
并列主体的行为义务
-/
def check_2621b1950e60_4 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .duty, "遵守经依法批准并公布的国土空间规划"⟩
theorem rule_2621b1950e60_4 (e : Evidence) :
    assess check_2621b1950e60_4 e = judge check_2621b1950e60_4.mode .yes ↔ e.applied check_2621b1950e60_4.context = .yes ∧
      (∃ c ∈ check_2621b1950e60_4.categories, e.identity c = .yes) ∧ e.observed check_2621b1950e60_4.action = .yes :=
  observed_iff check_2621b1950e60_4 e
example : tests check_2621b1950e60_4 =
    [.complied, .complied, .complied, .otherCase, .unknown, .otherCase, .unknown, .missing, .unknown] := by rfl

/- 《宁夏回族自治区地方储备粮管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a023c80dc5f7a
原文节选
第三十五条（节选）　任何单位和个人不得拒绝、拖延执行或者擅自改变储备粮动用命令或者指令。
并列主体的禁止行为
-/
def check_1fdda9137c3d_35 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .ban, "拒绝、拖延执行或者擅自改变储备粮动用命令或者指令"⟩
theorem rule_1fdda9137c3d_35 (e : Evidence) :
    assess check_1fdda9137c3d_35 e = judge check_1fdda9137c3d_35.mode .yes ↔ e.applied check_1fdda9137c3d_35.context = .yes ∧
      (∃ c ∈ check_1fdda9137c3d_35.categories, e.identity c = .yes) ∧ e.observed check_1fdda9137c3d_35.action = .yes :=
  observed_iff check_1fdda9137c3d_35 e
example : tests check_1fdda9137c3d_35 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

/- 《宁夏回族自治区城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963356d100760a
原文节选
第五条（节选）　任何单位和个人都有权对违反本条例的行为进行劝阻、检举和控告。
并列主体的权利行使
-/
def check_b31bf001f97b_5 : Rule :=
  ⟨"任何单位和个人都", [.unit, .individual], .right, "对违反本条例的行为进行劝阻、检举和控告"⟩
theorem rule_b31bf001f97b_5 (e : Evidence) :
    assess check_b31bf001f97b_5 e = judge check_b31bf001f97b_5.mode .yes ↔ e.applied check_b31bf001f97b_5.context = .yes ∧
      (∃ c ∈ check_b31bf001f97b_5.categories, e.identity c = .yes) ∧ e.observed check_b31bf001f97b_5.action = .yes :=
  observed_iff check_b31bf001f97b_5 e
example : tests check_b31bf001f97b_5 =
    [.exercised, .exercised, .exercised, .otherCase, .unknown, .otherCase, .unknown, .notExercised, .unknown] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c5321b007796
原文节选
第三十七条（节选）　任何组织或者个人都不得以任何方式干预选民或者代表自由行使选举权。
并列主体的禁止行为
-/
def check_da67b11b6fa3_37 : Rule :=
  ⟨"任何组织或者个人都", [.organization, .individual], .ban, "以任何方式干预选民或者代表自由行使选举权"⟩
theorem rule_da67b11b6fa3_37 (e : Evidence) :
    assess check_da67b11b6fa3_37 e = judge check_da67b11b6fa3_37.mode .yes ↔ e.applied check_da67b11b6fa3_37.context = .yes ∧
      (∃ c ∈ check_da67b11b6fa3_37.categories, e.identity c = .yes) ∧ e.observed check_da67b11b6fa3_37.action = .yes :=
  observed_iff check_da67b11b6fa3_37 e
example : tests check_da67b11b6fa3_37 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16165b7f8f
原文节选
第九条（节选）　任何单位和个人不得擅自移动和损毁标示牌。
并列主体的禁止行为
-/
def check_06422e514f3a_9 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .ban, "擅自移动和损毁标示牌"⟩
theorem rule_06422e514f3a_9 (e : Evidence) :
    assess check_06422e514f3a_9 e = judge check_06422e514f3a_9.mode .yes ↔ e.applied check_06422e514f3a_9.context = .yes ∧
      (∃ c ∈ check_06422e514f3a_9.categories, e.identity c = .yes) ∧ e.observed check_06422e514f3a_9.action = .yes :=
  observed_iff check_06422e514f3a_9 e
example : tests check_06422e514f3a_9 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5716c50713
原文节选
第四十三条（节选）　任何单位和个人不得侵占、挪用和任意调拨。
并列主体的禁止行为
-/
def check_14a8966173ab_43 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .ban, "侵占、挪用和任意调拨"⟩
theorem rule_14a8966173ab_43 (e : Evidence) :
    assess check_14a8966173ab_43 e = judge check_14a8966173ab_43.mode .yes ↔ e.applied check_14a8966173ab_43.context = .yes ∧
      (∃ c ∈ check_14a8966173ab_43.categories, e.identity c = .yes) ∧ e.observed check_14a8966173ab_43.action = .yes :=
  observed_iff check_14a8966173ab_43 e
example : tests check_14a8966173ab_43 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e395bbe0e3b
原文节选
第三十四条（节选）　从事新能源技术和产品推广的单位和个人，应当推广技术成熟、性能先进、质量合格、安全可靠的技术和产品。
并列主体的行为义务
-/
def check_cc38368cd389_34 : Rule :=
  ⟨"从事新能源技术和产品推广的单位和个人，", [.unit, .individual], .duty, "推广技术成熟、性能先进、质量合格、安全可靠的技术和产品"⟩
theorem rule_cc38368cd389_34 (e : Evidence) :
    assess check_cc38368cd389_34 e = judge check_cc38368cd389_34.mode .yes ↔ e.applied check_cc38368cd389_34.context = .yes ∧
      (∃ c ∈ check_cc38368cd389_34.categories, e.identity c = .yes) ∧ e.observed check_cc38368cd389_34.action = .yes :=
  observed_iff check_cc38368cd389_34 e
example : tests check_cc38368cd389_34 =
    [.complied, .complied, .complied, .otherCase, .unknown, .otherCase, .unknown, .missing, .unknown] := by rfl

/- 《宁夏回族自治区市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a024214e83641
原文节选
第二十二条（节选）　一切单位和个人都应当保持建筑物的整洁、美观。
并列主体的行为义务
-/
def check_788d88d6087e_22 : Rule :=
  ⟨"一切单位和个人都", [.unit, .individual], .duty, "保持建筑物的整洁、美观"⟩
theorem rule_788d88d6087e_22 (e : Evidence) :
    assess check_788d88d6087e_22 e = judge check_788d88d6087e_22.mode .yes ↔ e.applied check_788d88d6087e_22.context = .yes ∧
      (∃ c ∈ check_788d88d6087e_22.categories, e.identity c = .yes) ∧ e.observed check_788d88d6087e_22.action = .yes :=
  observed_iff check_788d88d6087e_22 e
example : tests check_788d88d6087e_22 =
    [.complied, .complied, .complied, .otherCase, .unknown, .otherCase, .unknown, .missing, .unknown] := by rfl

/- 《宁夏回族自治区建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633575fa07674
原文节选
第六条（节选）　任何单位和个人不得妨碍或阻挠依法进行的建筑活动。
并列主体的禁止行为
-/
def check_270a545e5fe5_6 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .ban, "妨碍或阻挠依法进行的建筑活动"⟩
theorem rule_270a545e5fe5_6 (e : Evidence) :
    assess check_270a545e5fe5_6 e = judge check_270a545e5fe5_6.mode .yes ↔ e.applied check_270a545e5fe5_6.context = .yes ∧
      (∃ c ∈ check_270a545e5fe5_6.categories, e.identity c = .yes) ∧ e.observed check_270a545e5fe5_6.action = .yes :=
  observed_iff check_270a545e5fe5_6 e
example : tests check_270a545e5fe5_6 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

/- 《宁夏回族自治区引黄古灌区世界灌溉工程遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742a112944736d
原文节选
第九条（节选）　任何单位和个人有权对破坏和损毁引黄古灌区遗产的行为进行劝阻、投诉、检举和控告。
并列主体的权利行使
-/
def check_12ea20c4d814_9 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .right, "对破坏和损毁引黄古灌区遗产的行为进行劝阻、投诉、检举和控告"⟩
theorem rule_12ea20c4d814_9 (e : Evidence) :
    assess check_12ea20c4d814_9 e = judge check_12ea20c4d814_9.mode .yes ↔ e.applied check_12ea20c4d814_9.context = .yes ∧
      (∃ c ∈ check_12ea20c4d814_9.categories, e.identity c = .yes) ∧ e.observed check_12ea20c4d814_9.action = .yes :=
  observed_iff check_12ea20c4d814_9 e
example : tests check_12ea20c4d814_9 =
    [.exercised, .exercised, .exercised, .otherCase, .unknown, .otherCase, .unknown, .notExercised, .unknown] := by rfl

/- 《宁夏回族自治区抗旱防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf43400f27
原文节选
第二十二条（节选）　任何单位和个人不得破坏、侵占、毁损抗旱防汛设施。
并列主体的禁止行为
-/
def check_d4cfe08f06ad_22 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .ban, "破坏、侵占、毁损抗旱防汛设施"⟩
theorem rule_d4cfe08f06ad_22 (e : Evidence) :
    assess check_d4cfe08f06ad_22 e = judge check_d4cfe08f06ad_22.mode .yes ↔ e.applied check_d4cfe08f06ad_22.context = .yes ∧
      (∃ c ∈ check_d4cfe08f06ad_22.categories, e.identity c = .yes) ∧ e.observed check_d4cfe08f06ad_22.action = .yes :=
  observed_iff check_d4cfe08f06ad_22 e
example : tests check_d4cfe08f06ad_22 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

/- 《宁夏回族自治区政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638ff5a46551d7
原文节选
第七条（节选）　任何单位和个人有权举报非税收入管理中的违法行为。
并列主体的权利行使
-/
def check_fbc7bc9088fc_7 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .right, "举报非税收入管理中的违法行为"⟩
theorem rule_fbc7bc9088fc_7 (e : Evidence) :
    assess check_fbc7bc9088fc_7 e = judge check_fbc7bc9088fc_7.mode .yes ↔ e.applied check_fbc7bc9088fc_7.context = .yes ∧
      (∃ c ∈ check_fbc7bc9088fc_7.categories, e.identity c = .yes) ∧ e.observed check_fbc7bc9088fc_7.action = .yes :=
  observed_iff check_fbc7bc9088fc_7 e
example : tests check_fbc7bc9088fc_7 =
    [.exercised, .exercised, .exercised, .otherCase, .unknown, .otherCase, .unknown, .notExercised, .unknown] := by rfl

/- 《宁夏回族自治区政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638ff5a46551d7
原文节选
第十三条（节选）　任何单位和个人不得擅自印制财政收入票据。
并列主体的禁止行为
-/
def check_fbc7bc9088fc_13 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .ban, "擅自印制财政收入票据"⟩
theorem rule_fbc7bc9088fc_13 (e : Evidence) :
    assess check_fbc7bc9088fc_13 e = judge check_fbc7bc9088fc_13.mode .yes ↔ e.applied check_fbc7bc9088fc_13.context = .yes ∧
      (∃ c ∈ check_fbc7bc9088fc_13.categories, e.identity c = .yes) ∧ e.observed check_fbc7bc9088fc_13.action = .yes :=
  observed_iff check_fbc7bc9088fc_13 e
example : tests check_fbc7bc9088fc_13 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

/- 《宁夏回族自治区机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036c0b3bd3a08
原文节选
第十九条（节选）　任何单位和个人不得擅自拆除、闲置或者更改油气回收装置。
并列主体的禁止行为
-/
def check_5131b4984288_19 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .ban, "擅自拆除、闲置或者更改油气回收装置"⟩
theorem rule_5131b4984288_19 (e : Evidence) :
    assess check_5131b4984288_19 e = judge check_5131b4984288_19.mode .yes ↔ e.applied check_5131b4984288_19.context = .yes ∧
      (∃ c ∈ check_5131b4984288_19.categories, e.identity c = .yes) ∧ e.observed check_5131b4984288_19.action = .yes :=
  observed_iff check_5131b4984288_19 e
example : tests check_5131b4984288_19 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

/- 《宁夏回族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036be46c939c4
原文节选
第十九条（节选）　任何单位和个人不得向雨水收集口排放或者倾倒污水、垃圾、粪便。
并列主体的禁止行为
-/
def check_5481e0afd7a1_19 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .ban, "向雨水收集口排放或者倾倒污水、垃圾、粪便"⟩
theorem rule_5481e0afd7a1_19 (e : Evidence) :
    assess check_5481e0afd7a1_19 e = judge check_5481e0afd7a1_19.mode .yes ↔ e.applied check_5481e0afd7a1_19.context = .yes ∧
      (∃ c ∈ check_5481e0afd7a1_19.categories, e.identity c = .yes) ∧ e.observed check_5481e0afd7a1_19.action = .yes :=
  observed_iff check_5481e0afd7a1_19 e
example : tests check_5481e0afd7a1_19 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

/- 《宁夏回族自治区清真食品管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c901403e7cb0
原文节选
第八条（节选）　任何单位和个人不得骗取、伪造、转让、租借、买卖《清真食品准营证》。
并列主体的禁止行为
-/
def check_90ce0cc03161_8 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .ban, "骗取、伪造、转让、租借、买卖《清真食品准营证》"⟩
theorem rule_90ce0cc03161_8 (e : Evidence) :
    assess check_90ce0cc03161_8 e = judge check_90ce0cc03161_8.mode .yes ↔ e.applied check_90ce0cc03161_8.context = .yes ∧
      (∃ c ∈ check_90ce0cc03161_8.categories, e.identity c = .yes) ∧ e.observed check_90ce0cc03161_8.action = .yes :=
  observed_iff check_90ce0cc03161_8 e
example : tests check_90ce0cc03161_8 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

/- 《宁夏回族自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f4f594a068e
原文节选
第二十条（节选）　未经批准，任何单位和个人不得擅自改变或者移动界标、界桩。
并列主体的禁止行为
-/
def check_d54ad78be947_20 : Rule :=
  ⟨"未经批准，任何单位和个人", [.unit, .individual], .ban, "擅自改变或者移动界标、界桩"⟩
theorem rule_d54ad78be947_20 (e : Evidence) :
    assess check_d54ad78be947_20 e = judge check_d54ad78be947_20.mode .yes ↔ e.applied check_d54ad78be947_20.context = .yes ∧
      (∃ c ∈ check_d54ad78be947_20.categories, e.identity c = .yes) ∧ e.observed check_d54ad78be947_20.action = .yes :=
  observed_iff check_d54ad78be947_20 e
example : tests check_d54ad78be947_20 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

/- 《宁夏回族自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a90782803c2b
原文节选
第十九条（节选）　任何单位和个人不得擅自占用城乡公厕规划用地或者改变其使用性质。
并列主体的禁止行为
-/
def check_7927c0488fde_19 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .ban, "擅自占用城乡公厕规划用地或者改变其使用性质"⟩
theorem rule_7927c0488fde_19 (e : Evidence) :
    assess check_7927c0488fde_19 e = judge check_7927c0488fde_19.mode .yes ↔ e.applied check_7927c0488fde_19.context = .yes ∧
      (∃ c ∈ check_7927c0488fde_19.categories, e.identity c = .yes) ∧ e.observed check_7927c0488fde_19.action = .yes :=
  observed_iff check_7927c0488fde_19 e
example : tests check_7927c0488fde_19 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

/- 《宁夏回族自治区知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1f545d26c85
原文节选
第三十三条（节选）　自然人、法人和非法人组织应当自觉强化知识产权保护意识和自律意识，提高自我保护能力，抵制知识产权违法行为。
并列主体的行为义务
-/
def check_34823ee79c50_33 : Rule :=
  ⟨"自然人、法人和非法人组织", [.naturalPerson, .legalPerson, .unincorporated], .duty, "自觉强化知识产权保护意识和自律意识，提高自我保护能力，抵制知识产权违法行为"⟩
theorem rule_34823ee79c50_33 (e : Evidence) :
    assess check_34823ee79c50_33 e = judge check_34823ee79c50_33.mode .yes ↔ e.applied check_34823ee79c50_33.context = .yes ∧
      (∃ c ∈ check_34823ee79c50_33.categories, e.identity c = .yes) ∧ e.observed check_34823ee79c50_33.action = .yes :=
  observed_iff check_34823ee79c50_33 e
example : tests check_34823ee79c50_33 =
    [.complied, .complied, .complied, .otherCase, .unknown, .otherCase, .unknown, .missing, .unknown] := by rfl

/- 《宁夏回族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8135afed2e41
原文节选
第四十六条（节选）　任何单位和个人不得在法律、法规或者国务院政策文件规定外增设惩戒措施或者在法定惩戒标准上加重惩戒。
并列主体的禁止行为
-/
def check_54615066a49c_46 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .ban, "在法律、法规或者国务院政策文件规定外增设惩戒措施或者在法定惩戒标准上加重惩戒"⟩
theorem rule_54615066a49c_46 (e : Evidence) :
    assess check_54615066a49c_46 e = judge check_54615066a49c_46.mode .yes ↔ e.applied check_54615066a49c_46.context = .yes ∧
      (∃ c ∈ check_54615066a49c_46.categories, e.identity c = .yes) ∧ e.observed check_54615066a49c_46.action = .yes :=
  observed_iff check_54615066a49c_46 e
example : tests check_54615066a49c_46 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

/- 《宁夏回族自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d66661207bf
原文节选
第五条（节选）　任何组织和个人不得以科普为名从事损害国家利益、社会公共利益或者他人合法权益的活动。
并列主体的禁止行为
-/
def check_01dabb1abfae_5 : Rule :=
  ⟨"任何组织和个人", [.organization, .individual], .ban, "以科普为名从事损害国家利益、社会公共利益或者他人合法权益的活动"⟩
theorem rule_01dabb1abfae_5 (e : Evidence) :
    assess check_01dabb1abfae_5 e = judge check_01dabb1abfae_5.mode .yes ↔ e.applied check_01dabb1abfae_5.context = .yes ∧
      (∃ c ∈ check_01dabb1abfae_5.categories, e.identity c = .yes) ∧ e.observed check_01dabb1abfae_5.action = .yes :=
  observed_iff check_01dabb1abfae_5 e
example : tests check_01dabb1abfae_5 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

/- 《宁夏回族自治区节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196333e6a005cd1
原文节选
第九条（节选）　任何单位和个人都应当依法履行节水义务。
并列主体的行为义务
-/
def check_fb7cbc8ec7c5_9 : Rule :=
  ⟨"任何单位和个人都", [.unit, .individual], .duty, "依法履行节水义务"⟩
theorem rule_fb7cbc8ec7c5_9 (e : Evidence) :
    assess check_fb7cbc8ec7c5_9 e = judge check_fb7cbc8ec7c5_9.mode .yes ↔ e.applied check_fb7cbc8ec7c5_9.context = .yes ∧
      (∃ c ∈ check_fb7cbc8ec7c5_9.categories, e.identity c = .yes) ∧ e.observed check_fb7cbc8ec7c5_9.action = .yes :=
  observed_iff check_fb7cbc8ec7c5_9 e
example : tests check_fb7cbc8ec7c5_9 =
    [.complied, .complied, .complied, .otherCase, .unknown, .otherCase, .unknown, .missing, .unknown] := by rfl

/- 《宁夏回族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39b471ad0323
原文节选
第四十四条（节选）　任何单位和个人不得损坏非物质文化遗产珍贵资料、实物、建筑物、场所、遗迹及其附属物。
并列主体的禁止行为
-/
def check_a37e4e8b3cfc_44 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .ban, "损坏非物质文化遗产珍贵资料、实物、建筑物、场所、遗迹及其附属物"⟩
theorem rule_a37e4e8b3cfc_44 (e : Evidence) :
    assess check_a37e4e8b3cfc_44 e = judge check_a37e4e8b3cfc_44.mode .yes ↔ e.applied check_a37e4e8b3cfc_44.context = .yes ∧
      (∃ c ∈ check_a37e4e8b3cfc_44.categories, e.identity c = .yes) ∧ e.observed check_a37e4e8b3cfc_44.action = .yes :=
  observed_iff check_a37e4e8b3cfc_44 e
example : tests check_a37e4e8b3cfc_44 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

/- 《宁夏回族自治区预防接种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5db1406a9
原文节选
第九条（节选）　未经指定的单位和个人不得从事预防接种工作。
并列主体的禁止行为
-/
def check_e7c441122edf_9 : Rule :=
  ⟨"未经指定的单位和个人", [.unit, .individual], .ban, "从事预防接种工作"⟩
theorem rule_e7c441122edf_9 (e : Evidence) :
    assess check_e7c441122edf_9 e = judge check_e7c441122edf_9.mode .yes ↔ e.applied check_e7c441122edf_9.context = .yes ∧
      (∃ c ∈ check_e7c441122edf_9.categories, e.identity c = .yes) ∧ e.observed check_e7c441122edf_9.action = .yes :=
  observed_iff check_e7c441122edf_9 e
example : tests check_e7c441122edf_9 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

end LocalLaw.Supplement
