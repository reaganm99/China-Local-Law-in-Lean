import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《呼和浩特市中心城区环城水带保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019192b8d3a90ee6
原文节选
第六条（节选）　市人民政府和新城区、回民区、玉泉区、赛罕区人民政府及其有关主管部门应当组织开展环城水带保护宣传教育，
组织开展活动
-/
def check_40258fe1ead0_6 : Rule := ⟨"市人民政府和新城区、回民区、玉泉区、赛罕区人民政府及其有关主管部门", .organizeConduct, "环城水带保护宣传教育"⟩
theorem rule_40258fe1ead0_6 (e : Evidence) :
    review check_40258fe1ead0_6 e = .missing ↔ gap check_40258fe1ead0_6 e :=
  gap_iff check_40258fe1ead0_6 e
example : tests check_40258fe1ead0_6 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《呼和浩特市促进中医药发展办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f74b1e82c1d2a
原文节选
第十三条（节选）　市、旗县区人民政府应当加强蒙医药基础研究工作，
加强工作
-/
def check_12f800b63261_13 : Rule := ⟨"市、旗县区人民政府", .strengthen, "蒙医药基础研究工作"⟩
theorem rule_12f800b63261_13 (e : Evidence) :
    review check_12f800b63261_13 e = .missing ↔ gap check_12f800b63261_13 e :=
  gap_iff check_12f800b63261_13 e
example : tests check_12f800b63261_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c9a01430a
原文节选
第十五条（节选）　市、旗、县、区人民政府应当加强造林绿化的科学研究，
加强工作
-/
def check_8b889ea7ac66_15 : Rule := ⟨"市、旗、县、区人民政府", .strengthen, "造林绿化的科学研究"⟩
theorem rule_8b889ea7ac66_15 (e : Evidence) :
    review check_8b889ea7ac66_15 e = .missing ↔ gap check_8b889ea7ac66_15 e :=
  gap_iff check_8b889ea7ac66_15 e
example : tests check_8b889ea7ac66_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48d5a825687d
原文节选
第四条（节选）　市、旗县人民政府应当加强公路路政管理工作的领导，
加强工作
-/
def check_36fb88c595ba_4 : Rule := ⟨"市、旗县人民政府", .strengthen, "公路路政管理工作的领导"⟩
theorem rule_36fb88c595ba_4 (e : Evidence) :
    review check_36fb88c595ba_4 e = .missing ↔ gap check_36fb88c595ba_4 e :=
  gap_iff check_36fb88c595ba_4 e
example : tests check_36fb88c595ba_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市博物馆发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190914495cb0448
原文节选
第四十一条（节选）　市、旗县区人民政府及其文物主管部门应当加强对博物馆管理服务工作的监督检查，
加强工作
-/
def check_088866b86a31_41 : Rule := ⟨"市、旗县区人民政府及其文物主管部门", .strengthen, "对博物馆管理服务工作的监督检查"⟩
theorem rule_088866b86a31_41 (e : Evidence) :
    review check_088866b86a31_41 e = .missing ↔ gap check_088866b86a31_41 e :=
  gap_iff check_088866b86a31_41 e
example : tests check_088866b86a31_41 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市大黑河郊野公园生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056bd8d6d404b
原文节选
第八条（节选）　市和土默特左旗、玉泉区、赛罕区人民政府及其有关部门应当加强大黑河郊野公园生态保护宣传教育。
加强工作
-/
def check_e2fa5d33bf04_8 : Rule := ⟨"市和土默特左旗、玉泉区、赛罕区人民政府及其有关部门", .strengthen, "大黑河郊野公园生态保护宣传教育"⟩
theorem rule_e2fa5d33bf04_8 (e : Evidence) :
    review check_e2fa5d33bf04_8 e = .missing ↔ gap check_e2fa5d33bf04_8 e :=
  gap_iff check_e2fa5d33bf04_8 e
example : tests check_e2fa5d33bf04_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48c9a7fb0ee5
原文节选
第十六条（节选）　市、旗县区人民政府人力资源和社会保障行政部门应当加强促进就业相关法律法规和政策的宣传，
加强工作
-/
def check_b867e2a67988_16 : Rule := ⟨"市、旗县区人民政府人力资源和社会保障行政部门", .strengthen, "促进就业相关法律法规和政策的宣传"⟩
theorem rule_b867e2a67988_16 (e : Evidence) :
    review check_b867e2a67988_16 e = .missing ↔ gap check_b867e2a67988_16 e :=
  gap_iff check_b867e2a67988_16 e
example : tests check_b867e2a67988_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48c9a7fb0ee5
原文节选
第四十一条（节选）　人力资源和社会保障行政部门应当加强村级劳动保障协理员队伍建设，
加强工作
-/
def check_b867e2a67988_41 : Rule := ⟨"人力资源和社会保障行政部门", .strengthen, "村级劳动保障协理员队伍建设"⟩
theorem rule_b867e2a67988_41 (e : Evidence) :
    review check_b867e2a67988_41 e = .missing ↔ gap check_b867e2a67988_41 e :=
  gap_iff check_b867e2a67988_41 e
example : tests check_b867e2a67988_41 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48c9a7fb0ee5
原文节选
第五十二条（节选）　财政、人力资源和社会保障行政部门应当加强就业补助资金管理，
加强工作
-/
def check_b867e2a67988_52 : Rule := ⟨"财政、人力资源和社会保障行政部门", .strengthen, "就业补助资金管理"⟩
theorem rule_b867e2a67988_52 (e : Evidence) :
    review check_b867e2a67988_52 e = .missing ↔ gap check_b867e2a67988_52 e :=
  gap_iff check_b867e2a67988_52 e
example : tests check_b867e2a67988_52 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48c9a7fb0ee5
原文节选
第五十三条（节选）　市、旗县区人民政府人力资源和社会保障行政部门应当加强就业领域的信用体系建设，
加强工作
-/
def check_b867e2a67988_53 : Rule := ⟨"市、旗县区人民政府人力资源和社会保障行政部门", .strengthen, "就业领域的信用体系建设"⟩
theorem rule_b867e2a67988_53 (e : Evidence) :
    review check_b867e2a67988_53 e = .missing ↔ gap check_b867e2a67988_53 e :=
  gap_iff check_b867e2a67988_53 e
example : tests check_b867e2a67988_53 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7105eb6f07cb
原文节选
第三十条（节选）　工会、共青团、妇联等群团组织应当组织开展具有群体特色的文明行为促进活动。
组织开展活动
-/
def check_693b3424b1c4_30 : Rule := ⟨"工会、共青团、妇联等群团组织", .organizeConduct, "具有群体特色的文明行为促进活动"⟩
theorem rule_693b3424b1c4_30 (e : Evidence) :
    review check_693b3424b1c4_30 e = .missing ↔ gap check_693b3424b1c4_30 e :=
  gap_iff check_693b3424b1c4_30 e
example : tests check_693b3424b1c4_30 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《呼和浩特市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bebe70a21ca6
原文节选
第五条（节选）　市、旗县区人民政府应当加强殡葬管理工作的领导，
加强工作
-/
def check_8804e5c6d0ff_5 : Rule := ⟨"市、旗县区人民政府", .strengthen, "殡葬管理工作的领导"⟩
theorem rule_8804e5c6d0ff_5 (e : Evidence) :
    review check_8804e5c6d0ff_5 e = .missing ↔ gap check_8804e5c6d0ff_5 e :=
  gap_iff check_8804e5c6d0ff_5 e
example : tests check_8804e5c6d0ff_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市气象条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb71c9442d0
原文节选
第五条（节选）　市、旗县区人民政府应当加强对气象工作的领导，
加强工作
-/
def check_0b71e1d3bd4a_5 : Rule := ⟨"市、旗县区人民政府", .strengthen, "对气象工作的领导"⟩
theorem rule_0b71e1d3bd4a_5 (e : Evidence) :
    review check_0b71e1d3bd4a_5 e = .missing ↔ gap check_0b71e1d3bd4a_5 e :=
  gap_iff check_0b71e1d3bd4a_5 e
example : tests check_0b71e1d3bd4a_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市气象条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb71c9442d0
原文节选
第十七条（节选）　市、旗县区人民政府应当加强对气象为农服务工作的组织和领导，
加强工作
-/
def check_0b71e1d3bd4a_17 : Rule := ⟨"市、旗县区人民政府", .strengthen, "对气象为农服务工作的组织和领导"⟩
theorem rule_0b71e1d3bd4a_17 (e : Evidence) :
    review check_0b71e1d3bd4a_17 e = .missing ↔ gap check_0b71e1d3bd4a_17 e :=
  gap_iff check_0b71e1d3bd4a_17 e
example : tests check_0b71e1d3bd4a_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市气象条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb71c9442d0
原文节选
第二十一条（节选）　市、旗县区人民政府应当加强对人工影响天气工作的领导。
加强工作
-/
def check_0b71e1d3bd4a_21 : Rule := ⟨"市、旗县区人民政府", .strengthen, "对人工影响天气工作的领导"⟩
theorem rule_0b71e1d3bd4a_21 (e : Evidence) :
    review check_0b71e1d3bd4a_21 e = .missing ↔ gap check_0b71e1d3bd4a_21 e :=
  gap_iff check_0b71e1d3bd4a_21 e
example : tests check_0b71e1d3bd4a_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f52643f151889
原文节选
第四条（节选）　市、旗县区人民政府应当加强水土保持工作的统一领导。
加强工作
-/
def check_15edd20c3e19_4 : Rule := ⟨"市、旗县区人民政府", .strengthen, "水土保持工作的统一领导"⟩
theorem rule_15edd20c3e19_4 (e : Evidence) :
    review check_15edd20c3e19_4 e = .missing ↔ gap check_15edd20c3e19_4 e :=
  gap_iff check_15edd20c3e19_4 e
example : tests check_15edd20c3e19_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f52643f151889
原文节选
第二十四条（节选）　市、旗县区人民政府水行政主管部门应当加强水土保持监测工作，
加强工作
-/
def check_15edd20c3e19_24 : Rule := ⟨"市、旗县区人民政府水行政主管部门", .strengthen, "水土保持监测工作"⟩
theorem rule_15edd20c3e19_24 (e : Evidence) :
    review check_15edd20c3e19_24 e = .missing ↔ gap check_15edd20c3e19_24 e :=
  gap_iff check_15edd20c3e19_24 e
example : tests check_15edd20c3e19_24 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f52643f151889
原文节选
第二十七条（节选）　市、旗县区人民政府水行政主管部门应当加强水土保持监督管理，
加强工作
-/
def check_15edd20c3e19_27 : Rule := ⟨"市、旗县区人民政府水行政主管部门", .strengthen, "水土保持监督管理"⟩
theorem rule_15edd20c3e19_27 (e : Evidence) :
    review check_15edd20c3e19_27 e = .missing ↔ gap check_15edd20c3e19_27 e :=
  gap_iff check_15edd20c3e19_27 e
example : tests check_15edd20c3e19_27 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a70d135447dbd
原文节选
第四条（节选）　市、旗县区人民政府应当加强对水资源管理工作的领导，
加强工作
-/
def check_254c8a2a0995_4 : Rule := ⟨"市、旗县区人民政府", .strengthen, "对水资源管理工作的领导"⟩
theorem rule_254c8a2a0995_4 (e : Evidence) :
    review check_254c8a2a0995_4 e = .missing ↔ gap check_254c8a2a0995_4 e :=
  gap_iff check_254c8a2a0995_4 e
example : tests check_254c8a2a0995_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a70d135447dbd
原文节选
第二十五条（节选）　市、旗县区人民政府应当加强对节约用水工作的领导，
加强工作
-/
def check_254c8a2a0995_25 : Rule := ⟨"市、旗县区人民政府", .strengthen, "对节约用水工作的领导"⟩
theorem rule_254c8a2a0995_25 (e : Evidence) :
    review check_254c8a2a0995_25 e = .missing ↔ gap check_254c8a2a0995_25 e :=
  gap_iff check_254c8a2a0995_25 e
example : tests check_254c8a2a0995_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a70d135447dbd
原文节选
第三十一条（节选）　公共供水企业和自建用水管网设施的单位应当加强供水设施运行管理与技术改造，
加强工作
-/
def check_254c8a2a0995_31 : Rule := ⟨"公共供水企业和自建用水管网设施的单位", .strengthen, "供水设施运行管理与技术改造"⟩
theorem rule_254c8a2a0995_31 (e : Evidence) :
    review check_254c8a2a0995_31 e = .missing ↔ gap check_254c8a2a0995_31 e :=
  gap_iff check_254c8a2a0995_31 e
example : tests check_254c8a2a0995_31 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019192be11770f17
原文节选
第十六条（节选）　建设单位应当组织对建设工程项目中海绵城市建设内容进行专项验收。
组织活动
-/
def check_ca3361116b48_16 : Rule := ⟨"建设单位", .organize, "对建设工程项目中海绵城市建设内容进行专项验收"⟩
theorem rule_ca3361116b48_16 (e : Evidence) :
    review check_ca3361116b48_16 e = .missing ↔ gap check_ca3361116b48_16 e :=
  gap_iff check_ca3361116b48_16 e
example : tests check_ca3361116b48_16 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《呼和浩特市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282003126189
原文节选
第三十六条（节选）　市和旗县区人民政府应当开展卫生单位、无烟单位、文明单位创建活动，
开展活动
-/
def check_0efe65f382f1_36 : Rule := ⟨"市和旗县区人民政府", .conduct, "卫生单位、无烟单位、文明单位创建活动"⟩
theorem rule_0efe65f382f1_36 (e : Evidence) :
    review check_0efe65f382f1_36 e = .missing ↔ gap check_0efe65f382f1_36 e :=
  gap_iff check_0efe65f382f1_36 e
example : tests check_0efe65f382f1_36 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《呼和浩特市生物制造产业创新发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a118decf6b7e98
原文节选
第四条（节选）　市、有关旗县区人民政府应当加强对生物制造产业创新发展的组织领导，
加强工作
-/
def check_e636eba15350_4 : Rule := ⟨"市、有关旗县区人民政府", .strengthen, "对生物制造产业创新发展的组织领导"⟩
theorem rule_e636eba15350_4 (e : Evidence) :
    review check_e636eba15350_4 e = .missing ↔ gap check_e636eba15350_4 e :=
  gap_iff check_e636eba15350_4 e
example : tests check_e636eba15350_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市生物制造产业创新发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a118decf6b7e98
原文节选
第十七条（节选）　市、有关旗县区人民政府及其自然资源等部门应当加强生物制造产业用地保障，
加强工作
-/
def check_e636eba15350_17 : Rule := ⟨"市、有关旗县区人民政府及其自然资源等部门", .strengthen, "生物制造产业用地保障"⟩
theorem rule_e636eba15350_17 (e : Evidence) :
    review check_e636eba15350_17 e = .missing ↔ gap check_e636eba15350_17 e :=
  gap_iff check_e636eba15350_17 e
example : tests check_e636eba15350_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市生物制造产业创新发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a118decf6b7e98
原文节选
第十九条（节选）　市、有关旗县区人民政府应当加强生物制造领域智能算力的供给与保障，
加强工作
-/
def check_e636eba15350_19 : Rule := ⟨"市、有关旗县区人民政府", .strengthen, "生物制造领域智能算力的供给与保障"⟩
theorem rule_e636eba15350_19 (e : Evidence) :
    review check_e636eba15350_19 e = .missing ↔ gap check_e636eba15350_19 e :=
  gap_iff check_e636eba15350_19 e
example : tests check_e636eba15350_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市生物制造产业创新发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a118decf6b7e98
原文节选
第二十五条（节选）　市、有关旗县区人民政府及生态环境等部门应当加强生物制造产业环境监管，
加强工作
-/
def check_e636eba15350_25 : Rule := ⟨"市、有关旗县区人民政府及生态环境等部门", .strengthen, "生物制造产业环境监管"⟩
theorem rule_e636eba15350_25 (e : Evidence) :
    review check_e636eba15350_25 e = .missing ↔ gap check_e636eba15350_25 e :=
  gap_iff check_e636eba15350_25 e
example : tests check_e636eba15350_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市电动自行车消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600a41e2a2f68
原文节选
第四条（节选）　市、旗县区人民政府应当加强组织领导，
加强工作
-/
def check_fd4f3347fa18_4 : Rule := ⟨"市、旗县区人民政府", .strengthen, "组织领导"⟩
theorem rule_fd4f3347fa18_4 (e : Evidence) :
    review check_fd4f3347fa18_4 e = .missing ↔ gap check_fd4f3347fa18_4 e :=
  gap_iff check_fd4f3347fa18_4 e
example : tests check_fd4f3347fa18_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d716f8d186f
原文节选
第四条（节选）　市、旗县区人民政府应当加强节约用水工作的领导，
加强工作
-/
def check_f1a076bad943_4 : Rule := ⟨"市、旗县区人民政府", .strengthen, "节约用水工作的领导"⟩
theorem rule_f1a076bad943_4 (e : Evidence) :
    review check_f1a076bad943_4 e = .missing ↔ gap check_f1a076bad943_4 e :=
  gap_iff check_f1a076bad943_4 e
example : tests check_f1a076bad943_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市草原丝绸之路公园文化轴带保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929d662a5a518a
原文节选
第四条（节选）　市人民政府和新城区、赛罕区人民政府应当加强组织领导，
加强工作
-/
def check_81a747b44da5_4 : Rule := ⟨"市人民政府和新城区、赛罕区人民政府", .strengthen, "组织领导"⟩
theorem rule_81a747b44da5_4 (e : Evidence) :
    review check_81a747b44da5_4 e = .missing ↔ gap check_81a747b44da5_4 e :=
  gap_iff check_81a747b44da5_4 e
example : tests check_81a747b44da5_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市草原丝绸之路公园文化轴带保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929d662a5a518a
原文节选
第六条（节选）　市人民政府和新城区、赛罕区人民政府及其有关部门应当组织开展文化轴带保护宣传教育，
组织开展活动
-/
def check_81a747b44da5_6 : Rule := ⟨"市人民政府和新城区、赛罕区人民政府及其有关部门", .organizeConduct, "文化轴带保护宣传教育"⟩
theorem rule_81a747b44da5_6 (e : Evidence) :
    review check_81a747b44da5_6 e = .missing ↔ gap check_81a747b44da5_6 e :=
  gap_iff check_81a747b44da5_6 e
example : tests check_81a747b44da5_6 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《呼和浩特市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018923ab464a274b
原文节选
第四十一条（节选）　市、区人民政府应当加强街道办事处信息化建设，
加强工作
-/
def check_f0d140b1bfe4_41 : Rule := ⟨"市、区人民政府", .strengthen, "街道办事处信息化建设"⟩
theorem rule_f0d140b1bfe4_41 (e : Evidence) :
    review check_f0d140b1bfe4_41 e = .missing ↔ gap check_f0d140b1bfe4_41 e :=
  gap_iff check_f0d140b1bfe4_41 e
example : tests check_f0d140b1bfe4_41 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018543d6ec5e4fa6
原文节选
第二十条（节选）　市、长城所在地旗县区人民政府及其有关部门应当加强同有关科研院所和组织的交流合作，
加强工作
-/
def check_c3a324e72b22_20 : Rule := ⟨"市、长城所在地旗县区人民政府及其有关部门", .strengthen, "同有关科研院所和组织的交流合作"⟩
theorem rule_c3a324e72b22_20 (e : Evidence) :
    review check_c3a324e72b22_20 e = .missing ↔ gap check_c3a324e72b22_20 e :=
  gap_iff check_c3a324e72b22_20 e
example : tests check_c3a324e72b22_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48cfb225681b
原文节选
第三十条（节选）　市、旗县区人民政府应当加强院前医疗急救信息化建设，
加强工作
-/
def check_46212efc5109_30 : Rule := ⟨"市、旗县区人民政府", .strengthen, "院前医疗急救信息化建设"⟩
theorem rule_46212efc5109_30 (e : Evidence) :
    review check_46212efc5109_30 e = .missing ↔ gap check_46212efc5109_30 e :=
  gap_iff check_46212efc5109_30 e
example : tests check_46212efc5109_30 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《呼和浩特经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197be4a14796ab1
原文节选
第二十四条（节选）　市人民政府应当加强对开发区产业发展、产业带集聚统筹指导，
加强工作
-/
def check_0cf026b22bab_24 : Rule := ⟨"市人民政府", .strengthen, "对开发区产业发展、产业带集聚统筹指导"⟩
theorem rule_0cf026b22bab_24 (e : Evidence) :
    review check_0cf026b22bab_24 e = .missing ↔ gap check_0cf026b22bab_24 e :=
  gap_iff check_0cf026b22bab_24 e
example : tests check_0cf026b22bab_24 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
