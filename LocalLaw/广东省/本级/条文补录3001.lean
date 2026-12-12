import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《广东省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284011ed7f8f
原文节选
第十条（节选）　对关系人体健康和人身、财产安全的产品，应当附有中文说明书；
附件内容核对
-/
def check_8eac5d407c67_10 : Rule := ⟨"对关系人体健康和人身、财产安全的产品，", .attach, none, "附有", "中文说明书", []⟩
theorem rule_8eac5d407c67_10 (e : Evidence) :
    review check_8eac5d407c67_10 e = .unmet ↔ deficient check_8eac5d407c67_10 e :=
  gap_iff check_8eac5d407c67_10 e
example : tests check_8eac5d407c67_10 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《广东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878ce3207024fb
原文节选
第三十八条（节选）　质询案必须写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_b244498400a5_38 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_b244498400a5_38 (e : Evidence) :
    review check_b244498400a5_38 e = .unmet ↔ deficient check_b244498400a5_38 e :=
  gap_iff check_b244498400a5_38 e
example : tests check_b244498400a5_38 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《广东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ee173276a5fc5
原文节选
第四十五条（节选）　罢免案应当写明罢免理由，
明示记载内容核对
-/
def check_716516e12e56_45 : Rule := ⟨"罢免案", .record, none, "写明", "罢免理由", []⟩
theorem rule_716516e12e56_45 (e : Evidence) :
    review check_716516e12e56_45 e = .unmet ↔ deficient check_716516e12e56_45 e :=
  gap_iff check_716516e12e56_45 e
example : tests check_716516e12e56_45 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《广东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ee173276a5fc5
原文节选
第四十九条（节选）　质询案应当写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_716516e12e56_49 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_716516e12e56_49 (e : Evidence) :
    review check_716516e12e56_49 e = .unmet ↔ deficient check_716516e12e56_49 e :=
  gap_iff check_716516e12e56_49 e
example : tests check_716516e12e56_49 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《广东省供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e825371e5
原文节选
第七条（节选）　电网专项规划应当包括变电设施及配电设施位置、电力线路设施及走廊、电力通信设施、地下电缆通道及其有关辅助设施等内容，
明确事项核对
-/
def check_ee428110763c_7 : Rule := ⟨"电网专项规划", .specify, none, "包括", "变电设施及配电设施位置、电力线路设施及走廊、电力通信设施、地下电缆通道及其有关辅助设施等内容", []⟩
theorem rule_ee428110763c_7 (e : Evidence) :
    review check_ee428110763c_7 e = .unmet ↔ deficient check_ee428110763c_7 e :=
  gap_iff check_ee428110763c_7 e
example : tests check_ee428110763c_7 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《广东省化妆品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a78a45700c1
原文节选
第二十条（节选）　委托双方应当签订委托生产合同，
签署事项核对
-/
def check_da649505dfcc_20 : Rule := ⟨"委托双方", .sign, none, "签订", "委托生产合同", []⟩
theorem rule_da649505dfcc_20 (e : Evidence) :
    review check_da649505dfcc_20 e = .unmet ↔ deficient check_da649505dfcc_20 e :=
  gap_iff check_da649505dfcc_20 e
example : tests check_da649505dfcc_20 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《广东省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b6960b9f43ccc
原文节选
第十六条（节选）　租用华侨私有房屋的组织和个人，应当依法订立租赁合同；
签署事项核对
-/
def check_09e86461a432_16 : Rule := ⟨"租用华侨私有房屋的组织和个人，", .sign, some "依法", "订立", "租赁合同", []⟩
theorem rule_09e86461a432_16 (e : Evidence) :
    review check_09e86461a432_16 e = .unmet ↔ deficient check_09e86461a432_16 e :=
  gap_iff check_09e86461a432_16 e
example : tests check_09e86461a432_16 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .unmet, .pending, .pending, .outside, .pending, .unmet] := by rfl

/- 《广东省各级人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018286ef5f173fdd
原文节选
第十九条（节选）　撤职案应当写明撤职的对象和理由，
明示记载内容核对
-/
def check_a81b6e60a31f_19 : Rule := ⟨"撤职案", .record, none, "写明", "撤职的对象和理由", []⟩
theorem rule_a81b6e60a31f_19 (e : Evidence) :
    review check_a81b6e60a31f_19 e = .unmet ↔ deficient check_a81b6e60a31f_19 e :=
  gap_iff check_a81b6e60a31f_19 e
example : tests check_a81b6e60a31f_19 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第八十六条（节选）　省人民代表大会常务委员会审查报请批准的设区的市的地方性法规时，发现其同省人民政府的规章相抵触的，应当作出处理决定。
文书及材料核对
-/
def check_a9ef6a47ad76_86 : Rule := ⟨"省人民代表大会常务委员会审查报请批准的设区的市的地方性法规时，发现其同省人民政府的规章相抵触的，", .submit, none, "作出", "处理决定", []⟩
theorem rule_a9ef6a47ad76_86 (e : Evidence) :
    review check_a9ef6a47ad76_86 e = .unmet ↔ deficient check_a9ef6a47ad76_86 e :=
  gap_iff check_a9ef6a47ad76_86 e
example : tests check_a9ef6a47ad76_86 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《广东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb799c2b1a
原文节选
第四十四条（节选）　同一建设期的建设内容应当包括相应的配套设施和绿地。
明确事项核对
-/
def check_af315c3996bd_44 : Rule := ⟨"同一建设期的建设内容", .specify, none, "包括", "相应的配套设施和绿地", []⟩
theorem rule_af315c3996bd_44 (e : Evidence) :
    review check_af315c3996bd_44 e = .unmet ↔ deficient check_af315c3996bd_44 e :=
  gap_iff check_af315c3996bd_44 e
example : tests check_af315c3996bd_44 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《广东省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284164fc00e3
原文节选
第十二条（节选）　民办学校聘用教师、职员，应当依法订立聘任合同，
签署事项核对
-/
def check_3af66db4b8d8_12 : Rule := ⟨"民办学校聘用教师、职员，", .sign, some "依法", "订立", "聘任合同", []⟩
theorem rule_3af66db4b8d8_12 (e : Evidence) :
    review check_3af66db4b8d8_12 e = .unmet ↔ deficient check_3af66db4b8d8_12 e :=
  gap_iff check_3af66db4b8d8_12 e
example : tests check_3af66db4b8d8_12 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .unmet, .pending, .pending, .outside, .pending, .unmet] := by rfl

/- 《广东省河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac79d494030
原文节选
第五条（节选）　乡镇、街道应当明确承担河湖长制实施工作的机构和人员。
明确事项核对
-/
def check_acca8ae37184_5 : Rule := ⟨"乡镇、街道", .specify, none, "明确", "承担河湖长制实施工作的机构和人员", []⟩
theorem rule_acca8ae37184_5 (e : Evidence) :
    review check_acca8ae37184_5 e = .unmet ↔ deficient check_acca8ae37184_5 e :=
  gap_iff check_acca8ae37184_5 e
example : tests check_acca8ae37184_5 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《广东省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c81208f18581d
原文节选
第十八条（节选）　河砂开采权出让合同应当包括采砂范围、采砂期限、采砂控制总量、作业方式、河砂开采权出让费用，
明确事项核对
-/
def check_bdb86caab565_18 : Rule := ⟨"河砂开采权出让合同", .specify, none, "包括", "采砂范围、采砂期限、采砂控制总量、作业方式、河砂开采权出让费用", []⟩
theorem rule_bdb86caab565_18 (e : Evidence) :
    review check_bdb86caab565_18 e = .unmet ↔ deficient check_bdb86caab565_18 e :=
  gap_iff check_bdb86caab565_18 e
example : tests check_bdb86caab565_18 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《广东省社会养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841dd9a015f
原文节选
第十四条（节选）　单位破产、终止或因其他原因中止经营清产核资时，清算人、单位必须分别通知单位所在地的社会保险经办机构，
说明与告知内容核对
-/
def check_dbc68c29efae_14 : Rule := ⟨"单位破产、终止或因其他原因中止经营清产核资时，清算人、单位", .explain, some "分别", "通知", "单位所在地的社会保险经办机构", []⟩
theorem rule_dbc68c29efae_14 (e : Evidence) :
    review check_dbc68c29efae_14 e = .unmet ↔ deficient check_dbc68c29efae_14 e :=
  gap_iff check_dbc68c29efae_14 e
example : tests check_dbc68c29efae_14 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .unmet, .pending, .pending, .outside, .pending, .unmet] := by rfl

/- 《广东省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643832ae301d
原文节选
第八十一条（节选）　地级市人民政府和县级人民政府民政部门应当明确相应工作机构和工作人员，
明确事项核对
-/
def check_8df9b92c80c1_81 : Rule := ⟨"地级市人民政府和县级人民政府民政部门", .specify, none, "明确", "相应工作机构和工作人员", []⟩
theorem rule_8df9b92c80c1_81 (e : Evidence) :
    review check_8df9b92c80c1_81 e = .unmet ↔ deficient check_8df9b92c80c1_81 e :=
  gap_iff check_8df9b92c80c1_81 e
example : tests check_8df9b92c80c1_81 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《广东省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128520c9211c2
原文节选
第十四条（节选）　建筑节能规划应当包括既有建筑节能改造、可再生能源开发利用、低能耗与绿色建筑发展计划。
明确事项核对
-/
def check_50409fafc431_14 : Rule := ⟨"建筑节能规划", .specify, none, "包括", "既有建筑节能改造、可再生能源开发利用、低能耗与绿色建筑发展计划", []⟩
theorem rule_50409fafc431_14 (e : Evidence) :
    review check_50409fafc431_14 e = .unmet ↔ deficient check_50409fafc431_14 e :=
  gap_iff check_50409fafc431_14 e
example : tests check_50409fafc431_14 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《广东省行政许可监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea89c12a0b
原文节选
第二十八条（节选）　其他组织行政许可评价的机关认为行政许可事项需要调整的，应当提出调整意见，
文书及材料核对
-/
def check_dcb392ab084b_28 : Rule := ⟨"其他组织行政许可评价的机关认为行政许可事项需要调整的，", .submit, none, "提出", "调整意见", []⟩
theorem rule_dcb392ab084b_28 (e : Evidence) :
    review check_dcb392ab084b_28 e = .unmet ↔ deficient check_dcb392ab084b_28 e :=
  gap_iff check_dcb392ab084b_28 e
example : tests check_dcb392ab084b_28 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《广东省预算审批监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f214f42ab1946
原文节选
第十一条（节选）　省人民政府财政部门还应当提供财政专项资金目录表，
文书及材料核对
-/
def check_591612901918_11 : Rule := ⟨"省人民政府财政部门还", .submit, none, "提供", "财政专项资金目录表", []⟩
theorem rule_591612901918_11 (e : Evidence) :
    review check_591612901918_11 e = .unmet ↔ deficient check_591612901918_11 e :=
  gap_iff check_591612901918_11 e
example : tests check_591612901918_11 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《广东省预算审批监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f214f42ab1946
原文节选
第三十八条（节选）　提交本级决算草案应当包括本级各部门决算报表。
明确事项核对
-/
def check_591612901918_38 : Rule := ⟨"提交本级决算草案", .specify, none, "包括", "本级各部门决算报表", []⟩
theorem rule_591612901918_38 (e : Evidence) :
    review check_591612901918_38 e = .unmet ↔ deficient check_591612901918_38 e :=
  gap_iff check_591612901918_38 e
example : tests check_591612901918_38 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
