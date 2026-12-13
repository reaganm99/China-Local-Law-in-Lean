import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《中国（湖南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e767ffe7c311c
原文节选
第十九条（节选）　依法保护投资者合法拥有的股权、知识产权、投资收益以及其他合法权益，符合条件的境外投资者可以自由转移其合法投资收益。
可选行为记录
-/
def check_d2f6b02d9abf_19 : Rule :=
  ⟨"依法保护投资者合法拥有的股权、知识产权、投资收益以及其他合法权益，符合条件的境外投资者", "自由转移其合法投资收益", .ordinary⟩
theorem rule_d2f6b02d9abf_19 (e : Evidence) :
    (review check_d2f6b02d9abf_19 e = success check_d2f6b02d9abf_19.mode ↔
      e.scope check_d2f6b02d9abf_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_d2f6b02d9abf_19 e = .yes ∧ e.actionRecord check_d2f6b02d9abf_19.action = .yes) ∧
    (review check_d2f6b02d9abf_19 e = .unused ↔
      e.scope check_d2f6b02d9abf_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_d2f6b02d9abf_19 e, unused_iff check_d2f6b02d9abf_19 e⟩
example : tests check_d2f6b02d9abf_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《湖南省人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189068fe8a7447b
原文节选
第七条（节选）　省人民代表大会常务委员会根据需要，可以将其负责办理的代表建议、批评和意见交省人民代表大会专门委员会、常务委员会办事机构或者工作机构具体办理。
可选行为记录
-/
def check_78973d791531_7 : Rule :=
  ⟨"省人民代表大会常务委员会根据需要，", "将其负责办理的代表建议、批评和意见交省人民代表大会专门委员会、常务委员会办事机构或者工作机构具体办理", .ordinary⟩
theorem rule_78973d791531_7 (e : Evidence) :
    (review check_78973d791531_7 e = success check_78973d791531_7.mode ↔
      e.scope check_78973d791531_7.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_78973d791531_7 e = .yes ∧ e.actionRecord check_78973d791531_7.action = .yes) ∧
    (review check_78973d791531_7 e = .unused ↔
      e.scope check_78973d791531_7.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_78973d791531_7 e, unused_iff check_78973d791531_7 e⟩
example : tests check_78973d791531_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《湖南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26411414c8a
原文节选
第十七条（节选）　秘书处由秘书长和副秘书长若干人组成，可以下设若干工作机构。
可选行为记录
-/
def check_af71b7de1f3a_17 : Rule :=
  ⟨"秘书处由秘书长和副秘书长若干人组成，", "下设若干工作机构", .ordinary⟩
theorem rule_af71b7de1f3a_17 (e : Evidence) :
    (review check_af71b7de1f3a_17 e = success check_af71b7de1f3a_17.mode ↔
      e.scope check_af71b7de1f3a_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_af71b7de1f3a_17 e = .yes ∧ e.actionRecord check_af71b7de1f3a_17.action = .yes) ∧
    (review check_af71b7de1f3a_17 e = .unused ↔
      e.scope check_af71b7de1f3a_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_af71b7de1f3a_17 e, unused_iff check_af71b7de1f3a_17 e⟩
example : tests check_af71b7de1f3a_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《湖南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26411414c8a
原文节选
第二十三条（节选）　省人民代表大会审议议案可以在代表团小组会议上或者代表团全体会议上进行。
可选行为记录
-/
def check_af71b7de1f3a_23 : Rule :=
  ⟨"省人民代表大会审议议案", "在代表团小组会议上或者代表团全体会议上进行", .ordinary⟩
theorem rule_af71b7de1f3a_23 (e : Evidence) :
    (review check_af71b7de1f3a_23 e = success check_af71b7de1f3a_23.mode ↔
      e.scope check_af71b7de1f3a_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_af71b7de1f3a_23 e = .yes ∧ e.actionRecord check_af71b7de1f3a_23.action = .yes) ∧
    (review check_af71b7de1f3a_23 e = .unused ↔
      e.scope check_af71b7de1f3a_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_af71b7de1f3a_23 e, unused_iff check_af71b7de1f3a_23 e⟩
example : tests check_af71b7de1f3a_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《湖南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26411414c8a
原文节选
第五十六条（节选）　主席团成员、代表团团长或者代表团推选的代表在主席团会议上可以就同一议题发言两次，第一次不超过十五分钟，第二次不超过十分钟。
可选行为记录
-/
def check_af71b7de1f3a_56 : Rule :=
  ⟨"主席团成员、代表团团长或者代表团推选的代表在主席团会议上", "就同一议题发言两次，第一次不超过十五分钟，第二次不超过十分钟", .ordinary⟩
theorem rule_af71b7de1f3a_56 (e : Evidence) :
    (review check_af71b7de1f3a_56 e = success check_af71b7de1f3a_56.mode ↔
      e.scope check_af71b7de1f3a_56.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_af71b7de1f3a_56 e = .yes ∧ e.actionRecord check_af71b7de1f3a_56.action = .yes) ∧
    (review check_af71b7de1f3a_56 e = .unused ↔
      e.scope check_af71b7de1f3a_56.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_af71b7de1f3a_56 e, unused_iff check_af71b7de1f3a_56 e⟩
example : tests check_af71b7de1f3a_56 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《湖南省传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb47019999d5e2a279d4
原文节选
第十二条（节选）　为适应生产生活和活化利用需要，在保证结构安全和保持传统风貌的前提下，可以对传统建筑通风采光、节能保温、电路、给排水和环境卫生等设施进行改造。
可选行为记录
-/
def check_a313fc5eb6e1_12 : Rule :=
  ⟨"为适应生产生活和活化利用需要，在保证结构安全和保持传统风貌的前提下，", "对传统建筑通风采光、节能保温、电路、给排水和环境卫生等设施进行改造", .ordinary⟩
theorem rule_a313fc5eb6e1_12 (e : Evidence) :
    (review check_a313fc5eb6e1_12 e = success check_a313fc5eb6e1_12.mode ↔
      e.scope check_a313fc5eb6e1_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_a313fc5eb6e1_12 e = .yes ∧ e.actionRecord check_a313fc5eb6e1_12.action = .yes) ∧
    (review check_a313fc5eb6e1_12 e = .unused ↔
      e.scope check_a313fc5eb6e1_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_a313fc5eb6e1_12 e, unused_iff check_a313fc5eb6e1_12 e⟩
example : tests check_a313fc5eb6e1_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《湖南省县级以下人民代表大会代表直接选举细则》
https://flk.npc.gov.cn/detail?id=ff8081817bc2fb63017bc30fc8fa00a2
原文节选
第十五条（节选）　散居的少数民族应选当地人民代表大会的代表，每一代表所代表的人口数可以少于当地人民代表大会每一代表所代表的人口数。
可选行为记录
-/
def check_27397d0c188a_15 : Rule :=
  ⟨"散居的少数民族应选当地人民代表大会的代表，每一代表所代表的人口数", "少于当地人民代表大会每一代表所代表的人口数", .ordinary⟩
theorem rule_27397d0c188a_15 (e : Evidence) :
    (review check_27397d0c188a_15 e = success check_27397d0c188a_15.mode ↔
      e.scope check_27397d0c188a_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_27397d0c188a_15 e = .yes ∧ e.actionRecord check_27397d0c188a_15.action = .yes) ∧
    (review check_27397d0c188a_15 e = .unused ↔
      e.scope check_27397d0c188a_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_27397d0c188a_15 e, unused_iff check_27397d0c188a_15 e⟩
example : tests check_27397d0c188a_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《湖南省县级以下人民代表大会代表直接选举细则》
https://flk.npc.gov.cn/detail?id=ff8081817bc2fb63017bc30fc8fa00a2
原文节选
第十六条（节选）　有少数民族聚居的县、不设区的市、市辖区、乡、民族乡、镇的人民代表大会代表的产生，按照当地的民族关系和居住状况，各少数民族选民可以单独或者联合选举。
可选行为记录
-/
def check_27397d0c188a_16 : Rule :=
  ⟨"有少数民族聚居的县、不设区的市、市辖区、乡、民族乡、镇的人民代表大会代表的产生，按照当地的民族关系和居住状况，各少数民族选民", "单独或者联合选举", .ordinary⟩
theorem rule_27397d0c188a_16 (e : Evidence) :
    (review check_27397d0c188a_16 e = success check_27397d0c188a_16.mode ↔
      e.scope check_27397d0c188a_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_27397d0c188a_16 e = .yes ∧ e.actionRecord check_27397d0c188a_16.action = .yes) ∧
    (review check_27397d0c188a_16 e = .unused ↔
      e.scope check_27397d0c188a_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_27397d0c188a_16 e, unused_iff check_27397d0c188a_16 e⟩
example : tests check_27397d0c188a_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《湖南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68e7a80949f3
原文节选
第三十一条（节选）　地方性法规案经常务委员会三次会议审议后，仍有重大问题需要进一步研究的，由主任会议提出，经联组会议或者全体会议同意，可以暂不付表决，交法制委员会进一步审议。
暂缓表决记录
-/
def check_fc8a9b27dd84_31 : Rule :=
  ⟨"地方性法规案经常务委员会三次会议审议后，仍有重大问题需要进一步研究的，由主任会议提出，经联组会议或者全体会议同意，", "暂不付表决，交法制委员会进一步审议", .deferVote⟩
theorem rule_fc8a9b27dd84_31 (e : Evidence) :
    (review check_fc8a9b27dd84_31 e = success check_fc8a9b27dd84_31.mode ↔
      e.scope check_fc8a9b27dd84_31.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_fc8a9b27dd84_31 e = .yes ∧ e.actionRecord check_fc8a9b27dd84_31.action = .yes) ∧
    (review check_fc8a9b27dd84_31 e = .unused ↔
      e.scope check_fc8a9b27dd84_31.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_fc8a9b27dd84_31 e, unused_iff check_fc8a9b27dd84_31 e⟩
example : tests check_fc8a9b27dd84_31 =
    [.voteDeferred, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .wrongRoute, .voteDeferred, .voteDeferred, .pending] := by rfl

/- 《湖南省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b16bcea13d49
原文节选
第十八条（节选）　高等学校、科研机构等事业单位可以选派符合条件的专业技术人员到中小企业挂职或者参与项目合作，加强对中小企业技术创新的源头支持。
可选行为记录
-/
def check_9df1f1e7481e_18 : Rule :=
  ⟨"高等学校、科研机构等事业单位", "选派符合条件的专业技术人员到中小企业挂职或者参与项目合作，加强对中小企业技术创新的源头支持", .ordinary⟩
theorem rule_9df1f1e7481e_18 (e : Evidence) :
    (review check_9df1f1e7481e_18 e = success check_9df1f1e7481e_18.mode ↔
      e.scope check_9df1f1e7481e_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_9df1f1e7481e_18 e = .yes ∧ e.actionRecord check_9df1f1e7481e_18.action = .yes) ∧
    (review check_9df1f1e7481e_18 e = .unused ↔
      e.scope check_9df1f1e7481e_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_9df1f1e7481e_18 e, unused_iff check_9df1f1e7481e_18 e⟩
example : tests check_9df1f1e7481e_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《湖南省实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1c12547a0d90
原文节选
第二十条（节选）　政府设立的研究开发机构、高等院校可以以本单位的名义，或者以本单位独资设立的负责资产管理的法人的名义将其持有的科技成果作价投资。
可选行为记录
-/
def check_47414119b925_20 : Rule :=
  ⟨"政府设立的研究开发机构、高等院校", "以本单位的名义，或者以本单位独资设立的负责资产管理的法人的名义将其持有的科技成果作价投资", .ordinary⟩
theorem rule_47414119b925_20 (e : Evidence) :
    (review check_47414119b925_20 e = success check_47414119b925_20.mode ↔
      e.scope check_47414119b925_20.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_47414119b925_20 e = .yes ∧ e.actionRecord check_47414119b925_20.action = .yes) ∧
    (review check_47414119b925_20 e = .unused ↔
      e.scope check_47414119b925_20.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_47414119b925_20 e, unused_iff check_47414119b925_20 e⟩
example : tests check_47414119b925_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《湖南省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08d43017bc2f50bcc010f
原文节选
第十六条（节选）　承包方之间为发展农业经济，可以自愿联合将土地承包经营权入股，从事农业合作生产。
可选行为记录
-/
def check_48c22238d545_16 : Rule :=
  ⟨"承包方之间为发展农业经济，", "自愿联合将土地承包经营权入股，从事农业合作生产", .ordinary⟩
theorem rule_48c22238d545_16 (e : Evidence) :
    (review check_48c22238d545_16 e = success check_48c22238d545_16.mode ↔
      e.scope check_48c22238d545_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_48c22238d545_16 e = .yes ∧ e.actionRecord check_48c22238d545_16.action = .yes) ∧
    (review check_48c22238d545_16 e = .unused ↔
      e.scope check_48c22238d545_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_48c22238d545_16 e, unused_iff check_48c22238d545_16 e⟩
example : tests check_48c22238d545_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《湖南省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80189069e0b574545
原文节选
第二十九条（节选）　从事传统手工业、服务业的农民，可以参照本办法设立相应的农民专业合作社。
可选行为记录
-/
def check_f303f6afd141_29 : Rule :=
  ⟨"从事传统手工业、服务业的农民，", "参照本办法设立相应的农民专业合作社", .ordinary⟩
theorem rule_f303f6afd141_29 (e : Evidence) :
    (review check_f303f6afd141_29 e = success check_f303f6afd141_29.mode ↔
      e.scope check_f303f6afd141_29.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f303f6afd141_29 e = .yes ∧ e.actionRecord check_f303f6afd141_29.action = .yes) ∧
    (review check_f303f6afd141_29 e = .unused ↔
      e.scope check_f303f6afd141_29.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f303f6afd141_29 e, unused_iff check_f303f6afd141_29 e⟩
example : tests check_f303f6afd141_29 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《湖南省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176936c33702390
原文节选
第五条（节选）　台湾同胞投资者投资的财产、工业产权、投资收益和其他合法权益，可以依法转让和继承。
可选行为记录
-/
def check_48b801e6f720_5 : Rule :=
  ⟨"台湾同胞投资者投资的财产、工业产权、投资收益和其他合法权益，", "依法转让和继承", .ordinary⟩
theorem rule_48b801e6f720_5 (e : Evidence) :
    (review check_48b801e6f720_5 e = success check_48b801e6f720_5.mode ↔
      e.scope check_48b801e6f720_5.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_48b801e6f720_5 e = .yes ∧ e.actionRecord check_48b801e6f720_5.action = .yes) ∧
    (review check_48b801e6f720_5 e = .unused ↔
      e.scope check_48b801e6f720_5.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_48b801e6f720_5 e, unused_iff check_48b801e6f720_5 e⟩
example : tests check_48b801e6f720_5 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《湖南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176938941341746
原文节选
第十一条（节选）　居民委员会主任、副主任和委员一般实行差额选举，如果多数居民提出的候选人未超过应选人名额，也可以实行等额选举。
可选行为记录
-/
def check_6751b24836d2_11 : Rule :=
  ⟨"居民委员会主任、副主任和委员一般实行差额选举，如果多数居民提出的候选人未超过应选人名额，也", "实行等额选举", .ordinary⟩
theorem rule_6751b24836d2_11 (e : Evidence) :
    (review check_6751b24836d2_11 e = success check_6751b24836d2_11.mode ↔
      e.scope check_6751b24836d2_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_6751b24836d2_11 e = .yes ∧ e.actionRecord check_6751b24836d2_11.action = .yes) ∧
    (review check_6751b24836d2_11 e = .unused ↔
      e.scope check_6751b24836d2_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_6751b24836d2_11 e, unused_iff check_6751b24836d2_11 e⟩
example : tests check_6751b24836d2_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《湖南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176938941341746
原文节选
第二十三条（节选）　居民委员会的工作经费及其来源，居民委员会成员的生活补贴费的范围、标准和来源，由不设区的市、市辖区、县人民政府或者上级人民政府规定并拨付，经居民会议同意可以从居民委员会的经济收入中给予适当补助。
可选行为记录
-/
def check_6751b24836d2_23 : Rule :=
  ⟨"居民委员会的工作经费及其来源，居民委员会成员的生活补贴费的范围、标准和来源，由不设区的市、市辖区、县人民政府或者上级人民政府规定并拨付，经居民会议同意", "从居民委员会的经济收入中给予适当补助", .ordinary⟩
theorem rule_6751b24836d2_23 (e : Evidence) :
    (review check_6751b24836d2_23 e = success check_6751b24836d2_23.mode ↔
      e.scope check_6751b24836d2_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_6751b24836d2_23 e = .yes ∧ e.actionRecord check_6751b24836d2_23.action = .yes) ∧
    (review check_6751b24836d2_23 e = .unused ↔
      e.scope check_6751b24836d2_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_6751b24836d2_23 e, unused_iff check_6751b24836d2_23 e⟩
example : tests check_6751b24836d2_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《湖南省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08894017bc2dcf21e0082
原文节选
第七条（节选）　各级工会委员会按照工会章程规定民主选举产生，实行任期制，可以连选连任。
可选行为记录
-/
def check_5b42be4ab311_7 : Rule :=
  ⟨"各级工会委员会按照工会章程规定民主选举产生，实行任期制，", "连选连任", .ordinary⟩
theorem rule_5b42be4ab311_7 (e : Evidence) :
    (review check_5b42be4ab311_7 e = success check_5b42be4ab311_7.mode ↔
      e.scope check_5b42be4ab311_7.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_5b42be4ab311_7 e = .yes ∧ e.actionRecord check_5b42be4ab311_7.action = .yes) ∧
    (review check_5b42be4ab311_7 e = .unused ↔
      e.scope check_5b42be4ab311_7.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_5b42be4ab311_7 e, unused_iff check_5b42be4ab311_7 e⟩
example : tests check_5b42be4ab311_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《湖南省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890693bbc64491
原文节选
第二条（节选）　审计机关根据工作需要，可以在其审计管辖范围内的财政、财务收支较大的地区或者重点部门、单位派出审计特派员。
可选行为记录
-/
def check_eea4adf1c38c_2 : Rule :=
  ⟨"审计机关根据工作需要，", "在其审计管辖范围内的财政、财务收支较大的地区或者重点部门、单位派出审计特派员", .ordinary⟩
theorem rule_eea4adf1c38c_2 (e : Evidence) :
    (review check_eea4adf1c38c_2 e = success check_eea4adf1c38c_2.mode ↔
      e.scope check_eea4adf1c38c_2.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_eea4adf1c38c_2 e = .yes ∧ e.actionRecord check_eea4adf1c38c_2.action = .yes) ∧
    (review check_eea4adf1c38c_2 e = .unused ↔
      e.scope check_eea4adf1c38c_2.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_eea4adf1c38c_2 e, unused_iff check_eea4adf1c38c_2 e⟩
example : tests check_eea4adf1c38c_2 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《湖南省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890693bbc64491
原文节选
第十八条（节选）　审计机关审计专项资金，可以延伸到专项资金使用单位与专项资金直接有关的财务收支。
可选行为记录
-/
def check_eea4adf1c38c_18 : Rule :=
  ⟨"审计机关审计专项资金，", "延伸到专项资金使用单位与专项资金直接有关的财务收支", .ordinary⟩
theorem rule_eea4adf1c38c_18 (e : Evidence) :
    (review check_eea4adf1c38c_18 e = success check_eea4adf1c38c_18.mode ↔
      e.scope check_eea4adf1c38c_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_eea4adf1c38c_18 e = .yes ∧ e.actionRecord check_eea4adf1c38c_18.action = .yes) ∧
    (review check_eea4adf1c38c_18 e = .unused ↔
      e.scope check_eea4adf1c38c_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_eea4adf1c38c_18 e, unused_iff check_eea4adf1c38c_18 e⟩
example : tests check_eea4adf1c38c_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《湖南省文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128055b2446f9
原文节选
第三十六条（节选）　核定公布为文物保护单位的纪念建筑物、古建筑或者代表性建筑，可以在文物行政部门指导下，建立博物馆、纪念馆或者辟为参观游览场所。
可选行为记录
-/
def check_62f449e0197c_36 : Rule :=
  ⟨"核定公布为文物保护单位的纪念建筑物、古建筑或者代表性建筑，", "在文物行政部门指导下，建立博物馆、纪念馆或者辟为参观游览场所", .ordinary⟩
theorem rule_62f449e0197c_36 (e : Evidence) :
    (review check_62f449e0197c_36 e = success check_62f449e0197c_36.mode ↔
      e.scope check_62f449e0197c_36.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_62f449e0197c_36 e = .yes ∧ e.actionRecord check_62f449e0197c_36.action = .yes) ∧
    (review check_62f449e0197c_36 e = .unused ↔
      e.scope check_62f449e0197c_36.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_62f449e0197c_36 e, unused_iff check_62f449e0197c_36 e⟩
example : tests check_62f449e0197c_36 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《湖南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c525be6071
原文节选
第十八条（节选）　业主委员会由五至十一人单数组成，每届任期三至五年，业主委员会委员可以连选连任。
可选行为记录
-/
def check_f6cb45b649f8_18 : Rule :=
  ⟨"业主委员会由五至十一人单数组成，每届任期三至五年，业主委员会委员", "连选连任", .ordinary⟩
theorem rule_f6cb45b649f8_18 (e : Evidence) :
    (review check_f6cb45b649f8_18 e = success check_f6cb45b649f8_18.mode ↔
      e.scope check_f6cb45b649f8_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f6cb45b649f8_18 e = .yes ∧ e.actionRecord check_f6cb45b649f8_18.action = .yes) ∧
    (review check_f6cb45b649f8_18 e = .unused ↔
      e.scope check_f6cb45b649f8_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f6cb45b649f8_18 e, unused_iff check_f6cb45b649f8_18 e⟩
example : tests check_f6cb45b649f8_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《湖南省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817192657b0
原文节选
第十三条（节选）　职工代表任期与职工代表大会任期相同，可以连选连任。
可选行为记录
-/
def check_ea90f1dccf19_13 : Rule :=
  ⟨"职工代表任期与职工代表大会任期相同，", "连选连任", .ordinary⟩
theorem rule_ea90f1dccf19_13 (e : Evidence) :
    (review check_ea90f1dccf19_13 e = success check_ea90f1dccf19_13.mode ↔
      e.scope check_ea90f1dccf19_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_ea90f1dccf19_13 e = .yes ∧ e.actionRecord check_ea90f1dccf19_13.action = .yes) ∧
    (review check_ea90f1dccf19_13 e = .unused ↔
      e.scope check_ea90f1dccf19_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_ea90f1dccf19_13 e, unused_iff check_ea90f1dccf19_13 e⟩
example : tests check_ea90f1dccf19_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
