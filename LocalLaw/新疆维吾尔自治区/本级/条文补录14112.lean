import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《新疆维吾尔自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a689433e6488
原文节选
第四十四条（节选）　任何单位和个人不得违法对外商投资设置准入限制或者歧视性条件。
并列主体的禁止行为
-/
def check_a23cba3fdac8_44 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .ban, "违法对外商投资设置准入限制或者歧视性条件"⟩
theorem rule_a23cba3fdac8_44 (e : Evidence) :
    assess check_a23cba3fdac8_44 e = judge check_a23cba3fdac8_44.mode .yes ↔ e.applied check_a23cba3fdac8_44.context = .yes ∧
      (∃ c ∈ check_a23cba3fdac8_44.categories, e.identity c = .yes) ∧ e.observed check_a23cba3fdac8_44.action = .yes :=
  observed_iff check_a23cba3fdac8_44 e
example : tests check_a23cba3fdac8_44 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

/- 《新疆维吾尔自治区农村集体经济组织资产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333246141eb
原文节选
第七条（节选）　对侵害农村集体经济组织资产的行为，任何组织和个人都有权检举、揭发和控告。
并列主体的权利行使
-/
def check_381786643e01_7 : Rule :=
  ⟨"对侵害农村集体经济组织资产的行为，任何组织和个人都", [.organization, .individual], .right, "检举、揭发和控告"⟩
theorem rule_381786643e01_7 (e : Evidence) :
    assess check_381786643e01_7 e = judge check_381786643e01_7.mode .yes ↔ e.applied check_381786643e01_7.context = .yes ∧
      (∃ c ∈ check_381786643e01_7.categories, e.identity c = .yes) ∧ e.observed check_381786643e01_7.action = .yes :=
  observed_iff check_381786643e01_7 e
example : tests check_381786643e01_7 =
    [.exercised, .exercised, .exercised, .otherCase, .unknown, .otherCase, .unknown, .notExercised, .unknown] := by rfl

/- 《新疆维吾尔自治区农村集体经济组织资产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333246141eb
原文节选
第十六条（节选）　任何组织和个人都不得强令农村合作基金会投放资金或为其他组织和个人提供担保。
并列主体的禁止行为
-/
def check_381786643e01_16 : Rule :=
  ⟨"任何组织和个人都", [.organization, .individual], .ban, "强令农村合作基金会投放资金或为其他组织和个人提供担保"⟩
theorem rule_381786643e01_16 (e : Evidence) :
    assess check_381786643e01_16 e = judge check_381786643e01_16.mode .yes ↔ e.applied check_381786643e01_16.context = .yes ∧
      (∃ c ∈ check_381786643e01_16.categories, e.identity c = .yes) ∧ e.observed check_381786643e01_16.action = .yes :=
  observed_iff check_381786643e01_16 e
example : tests check_381786643e01_16 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

/- 《新疆维吾尔自治区农田水利条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019637e81e0d139e
原文节选
第二十三条（节选）　任何单位和个人有权对侵占、损毁农田水利工程设施的行为进行制止和举报。
并列主体的权利行使
-/
def check_9c89897a85b7_23 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .right, "对侵占、损毁农田水利工程设施的行为进行制止和举报"⟩
theorem rule_9c89897a85b7_23 (e : Evidence) :
    assess check_9c89897a85b7_23 e = judge check_9c89897a85b7_23.mode .yes ↔ e.applied check_9c89897a85b7_23.context = .yes ∧
      (∃ c ∈ check_9c89897a85b7_23.categories, e.identity c = .yes) ∧ e.observed check_9c89897a85b7_23.action = .yes :=
  observed_iff check_9c89897a85b7_23 e
example : tests check_9c89897a85b7_23 =
    [.exercised, .exercised, .exercised, .otherCase, .unknown, .otherCase, .unknown, .notExercised, .unknown] := by rfl

/- 《新疆维吾尔自治区去极端化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c59fd61e3171
原文节选
第七条（节选）　任何单位和个人应当自觉抵制和反对极端化，检举揭发极端化言行。
并列主体的行为义务
-/
def check_5d58f533b518_7 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .duty, "自觉抵制和反对极端化，检举揭发极端化言行"⟩
theorem rule_5d58f533b518_7 (e : Evidence) :
    assess check_5d58f533b518_7 e = judge check_5d58f533b518_7.mode .yes ↔ e.applied check_5d58f533b518_7.context = .yes ∧
      (∃ c ∈ check_5d58f533b518_7.categories, e.identity c = .yes) ∧ e.observed check_5d58f533b518_7.action = .yes :=
  observed_iff check_5d58f533b518_7 e
example : tests check_5d58f533b518_7 =
    [.complied, .complied, .complied, .otherCase, .unknown, .otherCase, .unknown, .missing, .unknown] := by rfl

/- 《新疆维吾尔自治区商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d5617161c0
原文节选
第三十八条（节选）　任何单位和个人不得擅自设立收费项目、提高收费标准和改变收费办法。
并列主体的禁止行为
-/
def check_d1a373923578_38 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .ban, "擅自设立收费项目、提高收费标准和改变收费办法"⟩
theorem rule_d1a373923578_38 (e : Evidence) :
    assess check_d1a373923578_38 e = judge check_d1a373923578_38.mode .yes ↔ e.applied check_d1a373923578_38.context = .yes ∧
      (∃ c ∈ check_d1a373923578_38.categories, e.identity c = .yes) ∧ e.observed check_d1a373923578_38.action = .yes :=
  observed_iff check_d1a373923578_38 e
example : tests check_d1a373923578_38 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

/- 《新疆维吾尔自治区塔里木河流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39dead2b76
原文节选
第九条（节选）　任何单位和个人不得向非法开垦的荒地供水、供电。
并列主体的禁止行为
-/
def check_8786994bacf9_9 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .ban, "向非法开垦的荒地供水、供电"⟩
theorem rule_8786994bacf9_9 (e : Evidence) :
    assess check_8786994bacf9_9 e = judge check_8786994bacf9_9.mode .yes ↔ e.applied check_8786994bacf9_9.context = .yes ∧
      (∃ c ∈ check_8786994bacf9_9.categories, e.identity c = .yes) ∧ e.observed check_8786994bacf9_9.action = .yes :=
  observed_iff check_8786994bacf9_9 e
example : tests check_8786994bacf9_9 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

/- 《新疆维吾尔自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b663051931bc6
原文节选
第三十二条（节选）　任何单位和个人不得违反规划兴建建设项目。
并列主体的禁止行为
-/
def check_f852ae56985f_32 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .ban, "违反规划兴建建设项目"⟩
theorem rule_f852ae56985f_32 (e : Evidence) :
    assess check_f852ae56985f_32 e = judge check_f852ae56985f_32.mode .yes ↔ e.applied check_f852ae56985f_32.context = .yes ∧
      (∃ c ∈ check_f852ae56985f_32.categories, e.identity c = .yes) ∧ e.observed check_f852ae56985f_32.action = .yes :=
  observed_iff check_f852ae56985f_32 e
example : tests check_f852ae56985f_32 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

/- 《新疆维吾尔自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce8a39ebb63f1
原文节选
第四十八条（节选）　任何组织或者个人不得编辑、制作、复制、运送、销售、散发、传播和张贴非法出版、非法编印或者非法入境的宗教出版物以及印刷品。
并列主体的禁止行为
-/
def check_bffa01816302_48 : Rule :=
  ⟨"任何组织或者个人", [.organization, .individual], .ban, "编辑、制作、复制、运送、销售、散发、传播和张贴非法出版、非法编印或者非法入境的宗教出版物以及印刷品"⟩
theorem rule_bffa01816302_48 (e : Evidence) :
    assess check_bffa01816302_48 e = judge check_bffa01816302_48.mode .yes ↔ e.applied check_bffa01816302_48.context = .yes ∧
      (∃ c ∈ check_bffa01816302_48.categories, e.identity c = .yes) ∧ e.observed check_bffa01816302_48.action = .yes :=
  observed_iff check_bffa01816302_48 e
example : tests check_bffa01816302_48 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

/- 《新疆维吾尔自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce8a39ebb63f1
原文节选
第五十条（节选）　任何组织或者个人不得非法收听、收看、传播境外宗教广播电视节目。
并列主体的禁止行为
-/
def check_bffa01816302_50 : Rule :=
  ⟨"任何组织或者个人", [.organization, .individual], .ban, "非法收听、收看、传播境外宗教广播电视节目"⟩
theorem rule_bffa01816302_50 (e : Evidence) :
    assess check_bffa01816302_50 e = judge check_bffa01816302_50.mode .yes ↔ e.applied check_bffa01816302_50.context = .yes ∧
      (∃ c ∈ check_bffa01816302_50.categories, e.identity c = .yes) ∧ e.observed check_bffa01816302_50.action = .yes :=
  observed_iff check_bffa01816302_50 e
example : tests check_bffa01816302_50 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2ca97a172a86
原文节选
第十一条（节选）　任何组织和个人不得扣留土地承包经营权证书或者林权证等证书。
并列主体的禁止行为
-/
def check_1a0bd231b1a7_11 : Rule :=
  ⟨"任何组织和个人", [.organization, .individual], .ban, "扣留土地承包经营权证书或者林权证等证书"⟩
theorem rule_1a0bd231b1a7_11 (e : Evidence) :
    assess check_1a0bd231b1a7_11 e = judge check_1a0bd231b1a7_11.mode .yes ↔ e.applied check_1a0bd231b1a7_11.context = .yes ∧
      (∃ c ∈ check_1a0bd231b1a7_11.categories, e.identity c = .yes) ∧ e.observed check_1a0bd231b1a7_11.action = .yes :=
  observed_iff check_1a0bd231b1a7_11 e
example : tests check_1a0bd231b1a7_11 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887859d3ee5
原文节选
第七条（节选）　任何单位和个人都应当遵守经依法批准并公布的城乡规划，服从规划管理。
并列主体的行为义务
-/
def check_751548831eca_7 : Rule :=
  ⟨"任何单位和个人都", [.unit, .individual], .duty, "遵守经依法批准并公布的城乡规划，服从规划管理"⟩
theorem rule_751548831eca_7 (e : Evidence) :
    assess check_751548831eca_7 e = judge check_751548831eca_7.mode .yes ↔ e.applied check_751548831eca_7.context = .yes ∧
      (∃ c ∈ check_751548831eca_7.categories, e.identity c = .yes) ∧ e.observed check_751548831eca_7.action = .yes :=
  observed_iff check_751548831eca_7 e
example : tests check_751548831eca_7 =
    [.complied, .complied, .complied, .otherCase, .unknown, .otherCase, .unknown, .missing, .unknown] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d718e5af52dca
原文节选
第二十四条（节选）　任何单位或者个人不得哄抢、私分、藏匿或者故意损毁文物。
并列主体的禁止行为
-/
def check_65f87b0c8753_24 : Rule :=
  ⟨"任何单位或者个人", [.unit, .individual], .ban, "哄抢、私分、藏匿或者故意损毁文物"⟩
theorem rule_65f87b0c8753_24 (e : Evidence) :
    assess check_65f87b0c8753_24 e = judge check_65f87b0c8753_24.mode .yes ↔ e.applied check_65f87b0c8753_24.context = .yes ∧
      (∃ c ∈ check_65f87b0c8753_24.categories, e.identity c = .yes) ∧ e.observed check_65f87b0c8753_24.action = .yes :=
  observed_iff check_65f87b0c8753_24 e
example : tests check_65f87b0c8753_24 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a0d7c40d2
原文节选
第二十八条（节选）　任何单位和个人不得擅自减免水土保持补偿费。
并列主体的禁止行为
-/
def check_8e3612cdba1d_28 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .ban, "擅自减免水土保持补偿费"⟩
theorem rule_8e3612cdba1d_28 (e : Evidence) :
    assess check_8e3612cdba1d_28 e = judge check_8e3612cdba1d_28.mode .yes ↔ e.applied check_8e3612cdba1d_28.context = .yes ∧
      (∃ c ∈ check_8e3612cdba1d_28.categories, e.identity c = .yes) ∧ e.observed check_8e3612cdba1d_28.action = .yes :=
  observed_iff check_8e3612cdba1d_28 e
example : tests check_8e3612cdba1d_28 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9c6a19c344e
原文节选
第十四条（节选）　在天然水域从事捕捞的单位和个人，必须向县级以上人民政府渔业行政主管部门申请捕捞许可证，并依法缴纳渔业资源增殖保护费。
并列主体的行为义务
-/
def check_671a464ead47_14 : Rule :=
  ⟨"在天然水域从事捕捞的单位和个人，", [.unit, .individual], .duty, "向县级以上人民政府渔业行政主管部门申请捕捞许可证，并依法缴纳渔业资源增殖保护费"⟩
theorem rule_671a464ead47_14 (e : Evidence) :
    assess check_671a464ead47_14 e = judge check_671a464ead47_14.mode .yes ↔ e.applied check_671a464ead47_14.context = .yes ∧
      (∃ c ∈ check_671a464ead47_14.categories, e.identity c = .yes) ∧ e.observed check_671a464ead47_14.action = .yes :=
  observed_iff check_671a464ead47_14 e
example : tests check_671a464ead47_14 =
    [.complied, .complied, .complied, .otherCase, .unknown, .otherCase, .unknown, .missing, .unknown] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第二条（节选）　在自治区行政区域内的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人，应当遵守《中华人民共和国道路交通安全法》、《中华人民共和国道路交通安全法实施条例》和本办法。
并列主体的行为义务
-/
def check_bed1f4886268_2 : Rule :=
  ⟨"在自治区行政区域内的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人，", [.unit, .individual], .duty, "遵守《中华人民共和国道路交通安全法》、《中华人民共和国道路交通安全法实施条例》和本办法"⟩
theorem rule_bed1f4886268_2 (e : Evidence) :
    assess check_bed1f4886268_2 e = judge check_bed1f4886268_2.mode .yes ↔ e.applied check_bed1f4886268_2.context = .yes ∧
      (∃ c ∈ check_bed1f4886268_2.categories, e.identity c = .yes) ∧ e.observed check_bed1f4886268_2.action = .yes :=
  observed_iff check_bed1f4886268_2 e
example : tests check_bed1f4886268_2 =
    [.complied, .complied, .complied, .otherCase, .unknown, .otherCase, .unknown, .missing, .unknown] := by rfl

/- 《新疆维吾尔自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39e77b16e1
原文节选
第七条（节选）　任何单位和个人不得妨碍和阻挠依法进行的建筑活动。
并列主体的禁止行为
-/
def check_3ed6fe051900_7 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .ban, "妨碍和阻挠依法进行的建筑活动"⟩
theorem rule_3ed6fe051900_7 (e : Evidence) :
    assess check_3ed6fe051900_7 e = judge check_3ed6fe051900_7.mode .yes ↔ e.applied check_3ed6fe051900_7.context = .yes ∧
      (∃ c ∈ check_3ed6fe051900_7.categories, e.identity c = .yes) ∧ e.observed check_3ed6fe051900_7.action = .yes :=
  observed_iff check_3ed6fe051900_7 e
example : tests check_3ed6fe051900_7 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

/- 《新疆维吾尔自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511473d1929f0
原文节选
第六条（节选）　任何组织或者个人不得指定、委派或者撤换村民委员会成员。
并列主体的禁止行为
-/
def check_dbf913d3f972_6 : Rule :=
  ⟨"任何组织或者个人", [.organization, .individual], .ban, "指定、委派或者撤换村民委员会成员"⟩
theorem rule_dbf913d3f972_6 (e : Evidence) :
    assess check_dbf913d3f972_6 e = judge check_dbf913d3f972_6.mode .yes ↔ e.applied check_dbf913d3f972_6.context = .yes ∧
      (∃ c ∈ check_dbf913d3f972_6.categories, e.identity c = .yes) ∧ e.observed check_dbf913d3f972_6.action = .yes :=
  observed_iff check_dbf913d3f972_6 e
example : tests check_dbf913d3f972_6 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

/- 《新疆维吾尔自治区棉花质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e91d199f23927
原文节选
第二十条（节选）　任何单位和个人有权检举棉花质量违法行为。
并列主体的权利行使
-/
def check_f236b964ad48_20 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .right, "检举棉花质量违法行为"⟩
theorem rule_f236b964ad48_20 (e : Evidence) :
    assess check_f236b964ad48_20 e = judge check_f236b964ad48_20.mode .yes ↔ e.applied check_f236b964ad48_20.context = .yes ∧
      (∃ c ∈ check_f236b964ad48_20.categories, e.identity c = .yes) ∧ e.observed check_f236b964ad48_20.action = .yes :=
  observed_iff check_f236b964ad48_20 e
example : tests check_f236b964ad48_20 =
    [.exercised, .exercised, .exercised, .otherCase, .unknown, .otherCase, .unknown, .notExercised, .unknown] := by rfl

/- 《新疆维吾尔自治区民族团结进步工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128258c9067f3
原文节选
第四十三条（节选）　任何组织和个人不得因地域、族别、宗教信仰及其他因素排斥、歧视和人为设置障碍，损害各族群众平等参与社会管理、市场竞争以及平等享受经济社会发展成果和基本公共服务的权利。
并列主体的禁止行为
-/
def check_8a20a2d4bd7c_43 : Rule :=
  ⟨"任何组织和个人", [.organization, .individual], .ban, "因地域、族别、宗教信仰及其他因素排斥、歧视和人为设置障碍，损害各族群众平等参与社会管理、市场竞争以及平等享受经济社会发展成果和基本公共服务的权利"⟩
theorem rule_8a20a2d4bd7c_43 (e : Evidence) :
    assess check_8a20a2d4bd7c_43 e = judge check_8a20a2d4bd7c_43.mode .yes ↔ e.applied check_8a20a2d4bd7c_43.context = .yes ∧
      (∃ c ∈ check_8a20a2d4bd7c_43.categories, e.identity c = .yes) ∧ e.observed check_8a20a2d4bd7c_43.action = .yes :=
  observed_iff check_8a20a2d4bd7c_43 e
example : tests check_8a20a2d4bd7c_43 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

/- 《新疆维吾尔自治区涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b06a1a3e929d9
原文节选
第十三条（节选）　有关单位和个人应当予以配合。
并列主体的行为义务
-/
def check_597bb242d9a8_13 : Rule :=
  ⟨"有关单位和个人", [.unit, .individual], .duty, "予以配合"⟩
theorem rule_597bb242d9a8_13 (e : Evidence) :
    assess check_597bb242d9a8_13 e = judge check_597bb242d9a8_13.mode .yes ↔ e.applied check_597bb242d9a8_13.context = .yes ∧
      (∃ c ∈ check_597bb242d9a8_13.categories, e.identity c = .yes) ∧ e.observed check_597bb242d9a8_13.action = .yes :=
  observed_iff check_597bb242d9a8_13 e
example : tests check_597bb242d9a8_13 =
    [.complied, .complied, .complied, .otherCase, .unknown, .otherCase, .unknown, .missing, .unknown] := by rfl

/- 《新疆维吾尔自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333208941d4
原文节选
第四十条（节选）　任何单位或者个人不得收购和销售无采矿许可证的单位或者个人开采的矿产品。
并列主体的禁止行为
-/
def check_262cd64c1084_40 : Rule :=
  ⟨"任何单位或者个人", [.unit, .individual], .ban, "收购和销售无采矿许可证的单位或者个人开采的矿产品"⟩
theorem rule_262cd64c1084_40 (e : Evidence) :
    assess check_262cd64c1084_40 e = judge check_262cd64c1084_40.mode .yes ↔ e.applied check_262cd64c1084_40.context = .yes ∧
      (∃ c ∈ check_262cd64c1084_40.categories, e.identity c = .yes) ∧ e.observed check_262cd64c1084_40.action = .yes :=
  observed_iff check_262cd64c1084_40 e
example : tests check_262cd64c1084_40 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

/- 《新疆维吾尔自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018611415a234dda
原文节选
第二十八条（节选）　未经本级人民政府批准，任何单位和个人不得擅自动用地方政府粮食储备。
并列主体的禁止行为
-/
def check_66cf3fe83bc4_28 : Rule :=
  ⟨"未经本级人民政府批准，任何单位和个人", [.unit, .individual], .ban, "擅自动用地方政府粮食储备"⟩
theorem rule_66cf3fe83bc4_28 (e : Evidence) :
    assess check_66cf3fe83bc4_28 e = judge check_66cf3fe83bc4_28.mode .yes ↔ e.applied check_66cf3fe83bc4_28.context = .yes ∧
      (∃ c ∈ check_66cf3fe83bc4_28.categories, e.identity c = .yes) ∧ e.observed check_66cf3fe83bc4_28.action = .yes :=
  observed_iff check_66cf3fe83bc4_28 e
example : tests check_66cf3fe83bc4_28 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

/- 《新疆维吾尔自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3167c2691529
原文节选
第十九条（节选）　任何单位和个人对违反统计法律、法规的行为，有权检举、揭发和控告。
并列主体的权利行使
-/
def check_411e0661be46_19 : Rule :=
  ⟨"任何单位和个人对违反统计法律、法规的行为，", [.unit, .individual], .right, "检举、揭发和控告"⟩
theorem rule_411e0661be46_19 (e : Evidence) :
    assess check_411e0661be46_19 e = judge check_411e0661be46_19.mode .yes ↔ e.applied check_411e0661be46_19.context = .yes ∧
      (∃ c ∈ check_411e0661be46_19.categories, e.identity c = .yes) ∧ e.observed check_411e0661be46_19.action = .yes :=
  observed_iff check_411e0661be46_19 e
example : tests check_411e0661be46_19 =
    [.exercised, .exercised, .exercised, .otherCase, .unknown, .otherCase, .unknown, .notExercised, .unknown] := by rfl

/- 《新疆维吾尔自治区计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39e8fa32dd
原文节选
第二条（节选）　在自治区行政区域内从事计量活动的单位和个人，必须遵守国家有关计量法律、法规和本条例。
并列主体的行为义务
-/
def check_5b2bb085cd4e_2 : Rule :=
  ⟨"在自治区行政区域内从事计量活动的单位和个人，", [.unit, .individual], .duty, "遵守国家有关计量法律、法规和本条例"⟩
theorem rule_5b2bb085cd4e_2 (e : Evidence) :
    assess check_5b2bb085cd4e_2 e = judge check_5b2bb085cd4e_2.mode .yes ↔ e.applied check_5b2bb085cd4e_2.context = .yes ∧
      (∃ c ∈ check_5b2bb085cd4e_2.categories, e.identity c = .yes) ∧ e.observed check_5b2bb085cd4e_2.action = .yes :=
  observed_iff check_5b2bb085cd4e_2 e
example : tests check_5b2bb085cd4e_2 =
    [.complied, .complied, .complied, .otherCase, .unknown, .otherCase, .unknown, .missing, .unknown] := by rfl

/- 《新疆维吾尔自治区计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39e8fa32dd
原文节选
第六条（节选）　使用强制检定计量器具的单位和个人，应当向当地市、县市场监督管理部门指定的计量检定机构申请周期检定。
并列主体的行为义务
-/
def check_5b2bb085cd4e_6 : Rule :=
  ⟨"使用强制检定计量器具的单位和个人，", [.unit, .individual], .duty, "向当地市、县市场监督管理部门指定的计量检定机构申请周期检定"⟩
theorem rule_5b2bb085cd4e_6 (e : Evidence) :
    assess check_5b2bb085cd4e_6 e = judge check_5b2bb085cd4e_6.mode .yes ↔ e.applied check_5b2bb085cd4e_6.context = .yes ∧
      (∃ c ∈ check_5b2bb085cd4e_6.categories, e.identity c = .yes) ∧ e.observed check_5b2bb085cd4e_6.action = .yes :=
  observed_iff check_5b2bb085cd4e_6 e
example : tests check_5b2bb085cd4e_6 =
    [.complied, .complied, .complied, .otherCase, .unknown, .otherCase, .unknown, .missing, .unknown] := by rfl

/- 《新疆维吾尔自治区野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9c9765534b4
原文节选
第二十条（节选）　取得采集证的单位和个人，应当按照采集证的规定进行采集，并在采集作业完成后7日内，向采集地县（市）野生植物行政主管部门申请查验。
并列主体的行为义务
-/
def check_e2f21b789202_20 : Rule :=
  ⟨"取得采集证的单位和个人，", [.unit, .individual], .duty, "按照采集证的规定进行采集，并在采集作业完成后7日内，向采集地县（市）野生植物行政主管部门申请查验"⟩
theorem rule_e2f21b789202_20 (e : Evidence) :
    assess check_e2f21b789202_20 e = judge check_e2f21b789202_20.mode .yes ↔ e.applied check_e2f21b789202_20.context = .yes ∧
      (∃ c ∈ check_e2f21b789202_20.categories, e.identity c = .yes) ∧ e.observed check_e2f21b789202_20.action = .yes :=
  observed_iff check_e2f21b789202_20 e
example : tests check_e2f21b789202_20 =
    [.complied, .complied, .complied, .otherCase, .unknown, .otherCase, .unknown, .missing, .unknown] := by rfl

/- 《新疆维吾尔自治区铁路安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6dec569861a4
原文节选
第十五条（节选）　任何单位和个人不得破坏和擅自移动安全保护区标桩或者标志。
并列主体的禁止行为
-/
def check_4dbc59060259_15 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .ban, "破坏和擅自移动安全保护区标桩或者标志"⟩
theorem rule_4dbc59060259_15 (e : Evidence) :
    assess check_4dbc59060259_15 e = judge check_4dbc59060259_15.mode .yes ↔ e.applied check_4dbc59060259_15.context = .yes ∧
      (∃ c ∈ check_4dbc59060259_15.categories, e.identity c = .yes) ∧ e.observed check_4dbc59060259_15.action = .yes :=
  observed_iff check_4dbc59060259_15 e
example : tests check_4dbc59060259_15 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

end LocalLaw.Supplement
