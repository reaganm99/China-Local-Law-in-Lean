import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《烟台市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016979f0406f635e
原文节选
第三条（节选）　全民阅读促进工作应当遵循政府主导、社会参与、保障重点、资源共享和普惠大众的原则，
同一记录办理事项核对
-/
def check_0c6c2b6f14c4_3 : Rule :=
  ⟨"全民阅读促进工作应当", false, .actFollow, "政府主导、社会参与、保障重点、资源共享和普惠大众的原则"⟩
theorem rule_0c6c2b6f14c4_3 (e : Evidence) :
    review check_0c6c2b6f14c4_3 e = .matched ↔ backed check_0c6c2b6f14c4_3 e :=
  matched_iff check_0c6c2b6f14c4_3 e
example : tests check_0c6c2b6f14c4_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《烟台市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb96e4f08b3
原文节选
第八条（节选）　广播、电视、报刊、网络等新闻媒体应当开展敬老、养老、助老宣传教育，
同一记录办理事项核对
-/
def check_bd1639866ec0_8 : Rule :=
  ⟨"广播、电视、报刊、网络等新闻媒体应当", false, .actCarryOut, "敬老、养老、助老宣传教育"⟩
theorem rule_bd1639866ec0_8 (e : Evidence) :
    review check_bd1639866ec0_8 e = .matched ↔ backed check_bd1639866ec0_8 e :=
  matched_iff check_bd1639866ec0_8 e
example : tests check_bd1639866ec0_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《烟台市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e793f026c3
原文节选
第三十四条（节选）　专门委员会审议地方性法规案时，应当召开全体会议审议，
同一记录办理事项核对
-/
def check_77fa3048e858_34 : Rule :=
  ⟨"专门委员会审议地方性法规案时，应当", false, .actConvene, "全体会议审议"⟩
theorem rule_77fa3048e858_34 (e : Evidence) :
    review check_77fa3048e858_34 e = .matched ↔ backed check_77fa3048e858_34 e :=
  matched_iff check_77fa3048e858_34 e
example : tests check_77fa3048e858_34 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《烟台市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e793f026c3
原文节选
第五十四条（节选）　地方性法规应当明确规定施行日期。
同一记录办理事项核对
-/
def check_77fa3048e858_54 : Rule :=
  ⟨"地方性法规应当", false, .actSpecify, "规定施行日期"⟩
theorem rule_77fa3048e858_54 (e : Evidence) :
    review check_77fa3048e858_54 e = .matched ↔ backed check_77fa3048e858_54 e :=
  matched_iff check_77fa3048e858_54 e
example : tests check_77fa3048e858_54 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《烟台市安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea35db2f1223
原文节选
第三十二条（节选）　事故发生单位、有关单位和个人应当配合事故调查工作，
同一记录办理事项核对
-/
def check_a3518b1c0700_32 : Rule :=
  ⟨"事故发生单位、有关单位和个人应当", false, .actAssist, "事故调查工作"⟩
theorem rule_a3518b1c0700_32 (e : Evidence) :
    review check_a3518b1c0700_32 e = .matched ↔ backed check_a3518b1c0700_32 e :=
  matched_iff check_a3518b1c0700_32 e
example : tests check_a3518b1c0700_32 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《烟台市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d52bae5ef2
原文节选
第三十五条（节选）　市、区（市）人民政府有关部门或者社会组织应当建立文明行为记录档案，
同一记录办理事项核对
-/
def check_b4325cb4e769_35 : Rule :=
  ⟨"市、区（市）人民政府有关部门或者社会组织应当", false, .actBuild, "文明行为记录档案"⟩
theorem rule_b4325cb4e769_35 (e : Evidence) :
    review check_b4325cb4e769_35 e = .matched ↔ backed check_b4325cb4e769_35 e :=
  matched_iff check_b4325cb4e769_35 e
example : tests check_b4325cb4e769_35 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《烟台市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356fe1980955
原文节选
第十八条（节选）　船舶修造企业是其修造船舶试航航行安全的责任主体，进行船舶试航时应当遵守船舶试航安全管理规定，
同一记录办理事项核对
-/
def check_f8f28f0c95a6_18 : Rule :=
  ⟨"船舶修造企业是其修造船舶试航航行安全的责任主体，进行船舶试航时应当", false, .actObserve, "船舶试航安全管理规定"⟩
theorem rule_f8f28f0c95a6_18 (e : Evidence) :
    review check_f8f28f0c95a6_18 e = .matched ↔ backed check_f8f28f0c95a6_18 e :=
  matched_iff check_f8f28f0c95a6_18 e
example : tests check_f8f28f0c95a6_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《烟台市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356fe1980955
原文节选
第二十三条（节选）　海洋开发项目建设、施工、运维单位应当落实海上交通安全主体责任，
同一记录办理事项核对
-/
def check_f8f28f0c95a6_23 : Rule :=
  ⟨"海洋开发项目建设、施工、运维单位应当", false, .actImplement, "海上交通安全主体责任"⟩
theorem rule_f8f28f0c95a6_23 (e : Evidence) :
    review check_f8f28f0c95a6_23 e = .matched ↔ backed check_f8f28f0c95a6_23 e :=
  matched_iff check_f8f28f0c95a6_23 e
example : tests check_f8f28f0c95a6_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《烟台市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356fe1980955
原文节选
第二十五条（节选）　海洋开发项目建设，应当设置建设期和营运期航标。
同一记录办理事项核对
-/
def check_f8f28f0c95a6_25 : Rule :=
  ⟨"海洋开发项目建设，应当", false, .actSetUp, "建设期和营运期航标"⟩
theorem rule_f8f28f0c95a6_25 (e : Evidence) :
    review check_f8f28f0c95a6_25 e = .matched ↔ backed check_f8f28f0c95a6_25 e :=
  matched_iff check_f8f28f0c95a6_25 e
example : tests check_f8f28f0c95a6_25 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《烟台市海洋生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d3ff8b5eea
原文节选
第八条（节选）　市、沿海区（市）人民政府应当建立健全湾长制，
同一记录办理事项核对
-/
def check_e4c982dcb40d_8 : Rule :=
  ⟨"市、沿海区（市）人民政府应当", false, .actBuildAndImprove, "湾长制"⟩
theorem rule_e4c982dcb40d_8 (e : Evidence) :
    review check_e4c982dcb40d_8 e = .matched ↔ backed check_e4c982dcb40d_8 e :=
  matched_iff check_e4c982dcb40d_8 e
example : tests check_e4c982dcb40d_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《烟台市海洋生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d3ff8b5eea
原文节选
第十一条（节选）　生态环境、自然资源和规划、海洋发展和渔业、交通运输、海事、海警等部门和单位，应当建立海洋生态环境执法协作机制，
同一记录办理事项核对
-/
def check_e4c982dcb40d_11 : Rule :=
  ⟨"生态环境、自然资源和规划、海洋发展和渔业、交通运输、海事、海警等部门和单位，应当", false, .actBuild, "海洋生态环境执法协作机制"⟩
theorem rule_e4c982dcb40d_11 (e : Evidence) :
    review check_e4c982dcb40d_11 e = .matched ↔ backed check_e4c982dcb40d_11 e :=
  matched_iff check_e4c982dcb40d_11 e
example : tests check_e4c982dcb40d_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《烟台市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f6e0fdd0d81
原文节选
第二十一条（节选）　城市雨水行泄通道、易发生内涝的路段、下沉式立交桥、城市绿地中湿塘、雨水湿地、蓄滞洪区等设置海绵城市设施区域，运营维护责任人应当设置必要的警示标识和监测预警装置，
同一记录办理事项核对
-/
def check_dc5d019adc77_21 : Rule :=
  ⟨"城市雨水行泄通道、易发生内涝的路段、下沉式立交桥、城市绿地中湿塘、雨水湿地、蓄滞洪区等设置海绵城市设施区域，运营维护责任人应当", false, .actSetUp, "必要的警示标识和监测预警装置"⟩
theorem rule_dc5d019adc77_21 (e : Evidence) :
    review check_dc5d019adc77_21 e = .matched ↔ backed check_dc5d019adc77_21 e :=
  matched_iff check_dc5d019adc77_21 e
example : tests check_dc5d019adc77_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《烟台市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58517892869
原文节选
第三十六条（节选）　新型研发机构应当完善内部治理结构，
同一记录办理事项核对
-/
def check_fe5095ff7cc8_36 : Rule :=
  ⟨"新型研发机构应当", false, .actImprove, "内部治理结构"⟩
theorem rule_fe5095ff7cc8_36 (e : Evidence) :
    review check_fe5095ff7cc8_36 e = .matched ↔ backed check_fe5095ff7cc8_36 e :=
  matched_iff check_fe5095ff7cc8_36 e
example : tests check_fe5095ff7cc8_36 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
