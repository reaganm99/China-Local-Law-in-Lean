import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《武汉东湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478eb3c2077c
原文节选
第七条（节选）　风景区内居民委员会、村民委员会应当协助风景区管委会和相关部门做好风景区的规划、保护、利用、服务和管理工作。
协助职责核对
-/
def check_423e666bec29_7 : Rule := ⟨"风景区内居民委员会、村民委员会", .assistance, "协助", "风景区管委会和相关部门做好风景区的规划、保护、利用、服务和管理工作"⟩
theorem rule_423e666bec29_7 (e : Evidence) :
    review check_423e666bec29_7 e = .met ↔ fulfilled check_423e666bec29_7 e :=
  met_iff check_423e666bec29_7 e
example : tests check_423e666bec29_7 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《武汉东湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478eb3c2077c
原文节选
第九条（节选）　市人民政府及风景区管委会应当加强风景区相关法律法规的宣传，
加强工作力度核对
-/
def check_423e666bec29_9 : Rule := ⟨"市人民政府及风景区管委会", .strengthen, "加强", "风景区相关法律法规的宣传"⟩
theorem rule_423e666bec29_9 (e : Evidence) :
    review check_423e666bec29_9 e = .met ↔ fulfilled check_423e666bec29_9 e :=
  met_iff check_423e666bec29_9 e
example : tests check_423e666bec29_9 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《武汉东湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478eb3c2077c
原文节选
第三十六条（节选）　风景区管委会应当促进旅游与商业、文化、卫生、体育、科教等领域的融合，
促进职责核对
-/
def check_423e666bec29_36 : Rule := ⟨"风景区管委会", .promotion, "促进", "旅游与商业、文化、卫生、体育、科教等领域的融合"⟩
theorem rule_423e666bec29_36 (e : Evidence) :
    review check_423e666bec29_36 e = .met ↔ fulfilled check_423e666bec29_36 e :=
  met_iff check_423e666bec29_36 e
example : tests check_423e666bec29_36 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《武汉市人力资源市场促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93eb3f147161
原文节选
第十三条（节选）　市、区人民政府应当支持建设符合需求的人力资源服务产业园，
支持职责核对
-/
def check_c217686a9158_13 : Rule := ⟨"市、区人民政府", .assistance, "支持", "建设符合需求的人力资源服务产业园"⟩
theorem rule_c217686a9158_13 (e : Evidence) :
    review check_c217686a9158_13 e = .met ↔ fulfilled check_c217686a9158_13 e :=
  met_iff check_c217686a9158_13 e
example : tests check_c217686a9158_13 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《武汉市人民代表大会及其常务委员会制定地方性法规办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e4f984eb6
原文节选
第二十条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_e5f148387d01_20 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_e5f148387d01_20 (e : Evidence) :
    review check_e5f148387d01_20 e = .met ↔ fulfilled check_e5f148387d01_20 e :=
  met_iff check_e5f148387d01_20 e
example : tests check_e5f148387d01_20 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《武汉市人民代表大会及其常务委员会制定地方性法规办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e4f984eb6
原文节选
第三十六条（节选）　列入常务委员会会议议程的地方性法规案，法制委员会、有关的专门委员会和常务委员会工作机构应当听取市人民代表大会代表及其他方面的意见。
听取职责核对
-/
def check_e5f148387d01_36 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，法制委员会、有关的专门委员会和常务委员会工作机构", .procedure, "听取", "市人民代表大会代表及其他方面的意见"⟩
theorem rule_e5f148387d01_36 (e : Evidence) :
    review check_e5f148387d01_36 e = .met ↔ fulfilled check_e5f148387d01_36 e :=
  met_iff check_e5f148387d01_36 e
example : tests check_e5f148387d01_36 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《武汉市企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982fff63406a1e
原文节选
第六条（节选）　市、区人力资源主管部门应当会同同级工会组织和工商业联合会、企业联合会、企业家协会等完善、落实协调劳动关系三方机制，
会同职责核对
-/
def check_eea03cf3f952_6 : Rule := ⟨"市、区人力资源主管部门", .coordination, "会同", "同级工会组织和工商业联合会、企业联合会、企业家协会等完善、落实协调劳动关系三方机制"⟩
theorem rule_eea03cf3f952_6 (e : Evidence) :
    review check_eea03cf3f952_6 e = .met ↔ fulfilled check_eea03cf3f952_6 e :=
  met_iff check_eea03cf3f952_6 e
example : tests check_eea03cf3f952_6 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《武汉市促进革命老区发展办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128281ea36aee
原文节选
第四条（节选）　市、区人民政府（含开发区、风景区、化工区管委会，下同）应当加强对革命老区建设工作的领导，
加强工作力度核对
-/
def check_c3fad2fc045b_4 : Rule := ⟨"市、区人民政府（含开发区、风景区、化工区管委会，下同）", .strengthen, "加强", "对革命老区建设工作的领导"⟩
theorem rule_c3fad2fc045b_4 (e : Evidence) :
    review check_c3fad2fc045b_4 e = .met ↔ fulfilled check_c3fad2fc045b_4 e :=
  met_iff check_c3fad2fc045b_4 e
example : tests check_c3fad2fc045b_4 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《武汉市促进革命老区发展办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128281ea36aee
原文节选
第十条（节选）　市人民政府、革命老区所在地的区人民政府应当加大革命老区教育投入，
加强工作力度核对
-/
def check_c3fad2fc045b_10 : Rule := ⟨"市人民政府、革命老区所在地的区人民政府", .strengthen, "加大", "革命老区教育投入"⟩
theorem rule_c3fad2fc045b_10 (e : Evidence) :
    review check_c3fad2fc045b_10 e = .met ↔ fulfilled check_c3fad2fc045b_10 e :=
  met_iff check_c3fad2fc045b_10 e
example : tests check_c3fad2fc045b_10 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《武汉市促进革命老区发展办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128281ea36aee
原文节选
第十一条（节选）　市人民政府、革命老区所在地的区人民政府应当推进革命老区公共图书馆、文化馆、体育场所等公共文化体育设施建设及维护管理。
推进职责核对
-/
def check_c3fad2fc045b_11 : Rule := ⟨"市人民政府、革命老区所在地的区人民政府", .promotion, "推进", "革命老区公共图书馆、文化馆、体育场所等公共文化体育设施建设及维护管理"⟩
theorem rule_c3fad2fc045b_11 (e : Evidence) :
    review check_c3fad2fc045b_11 e = .met ↔ fulfilled check_c3fad2fc045b_11 e :=
  met_iff check_c3fad2fc045b_11 e
example : tests check_c3fad2fc045b_11 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《武汉市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fffc181531a
原文节选
第四条（节选）　市、区人民政府（含武汉东湖新技术开发区、武汉长江新区、武汉经济技术开发区、武汉市东湖生态旅游风景区管理委员会，下同）应当加强对全民健身工作的领导，
加强工作力度核对
-/
def check_bb68b8c52b37_4 : Rule := ⟨"市、区人民政府（含武汉东湖新技术开发区、武汉长江新区、武汉经济技术开发区、武汉市东湖生态旅游风景区管理委员会，下同）", .strengthen, "加强", "对全民健身工作的领导"⟩
theorem rule_bb68b8c52b37_4 (e : Evidence) :
    review check_bb68b8c52b37_4 e = .met ↔ fulfilled check_bb68b8c52b37_4 e :=
  met_iff check_bb68b8c52b37_4 e
example : tests check_bb68b8c52b37_4 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《武汉市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fffc181531a
原文节选
第七条（节选）　每年体育宣传周期间，市、区人民政府应当组织开展全民健身宣传，
组织开展职责核对
-/
def check_bb68b8c52b37_7 : Rule := ⟨"每年体育宣传周期间，市、区人民政府", .combined, "组织开展", "全民健身宣传"⟩
theorem rule_bb68b8c52b37_7 (e : Evidence) :
    review check_bb68b8c52b37_7 e = .met ↔ fulfilled check_bb68b8c52b37_7 e :=
  met_iff check_bb68b8c52b37_7 e
example : tests check_bb68b8c52b37_7 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《武汉市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198166da34e5c9b
原文节选
第六条（节选）　工会、共产主义青年团、妇女联合会、残疾人联合会、科学技术协会、红十字会等人民团体，以及养老服务行业协会、老年人组织、慈善组织、志愿服务组织等社会组织，应当协同做好养老服务工作。
协同职责核对
-/
def check_44df46b30abd_6 : Rule := ⟨"工会、共产主义青年团、妇女联合会、残疾人联合会、科学技术协会、红十字会等人民团体，以及养老服务行业协会、老年人组织、慈善组织、志愿服务组织等社会组织，", .coordination, "协同", "做好养老服务工作"⟩
theorem rule_44df46b30abd_6 (e : Evidence) :
    review check_44df46b30abd_6 e = .met ↔ fulfilled check_44df46b30abd_6 e :=
  met_iff check_44df46b30abd_6 e
example : tests check_44df46b30abd_6 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《武汉市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdf2c3b2cf3
原文节选
第十五条（节选）　制定和实施城乡规划应当加强对城市山水特色景观的整体控制，
加强工作力度核对
-/
def check_052e8e0f0cf3_15 : Rule := ⟨"制定和实施城乡规划", .strengthen, "加强", "对城市山水特色景观的整体控制"⟩
theorem rule_052e8e0f0cf3_15 (e : Evidence) :
    review check_052e8e0f0cf3_15 e = .met ↔ fulfilled check_052e8e0f0cf3_15 e :=
  met_iff check_052e8e0f0cf3_15 e
example : tests check_052e8e0f0cf3_15 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《武汉市城市桥梁隧道安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffe728b655d
原文节选
第四条（节选）　市、区人民政府（含武汉东湖新技术开发区、武汉长江新区、武汉经济技术开发区、武汉市东湖生态旅游风景区管理委员会，下同）应当加强对城市桥梁、隧道安全管理工作的领导，
加强工作力度核对
-/
def check_3bfa5491c2b0_4 : Rule := ⟨"市、区人民政府（含武汉东湖新技术开发区、武汉长江新区、武汉经济技术开发区、武汉市东湖生态旅游风景区管理委员会，下同）", .strengthen, "加强", "对城市桥梁、隧道安全管理工作的领导"⟩
theorem rule_3bfa5491c2b0_4 (e : Evidence) :
    review check_3bfa5491c2b0_4 e = .met ↔ fulfilled check_3bfa5491c2b0_4 e :=
  met_iff check_3bfa5491c2b0_4 e
example : tests check_3bfa5491c2b0_4 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《武汉市城市桥梁隧道安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffe728b655d
原文节选
第三十条（节选）　施工作业完成后，养护人应当督促施工单位迅速清除障碍物等安全隐患，
督促职责核对
-/
def check_3bfa5491c2b0_30 : Rule := ⟨"施工作业完成后，养护人", .procedure, "督促", "施工单位迅速清除障碍物等安全隐患"⟩
theorem rule_3bfa5491c2b0_30 (e : Evidence) :
    review check_3bfa5491c2b0_30 e = .met ↔ fulfilled check_3bfa5491c2b0_30 e :=
  met_iff check_3bfa5491c2b0_30 e
example : tests check_3bfa5491c2b0_30 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《武汉市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c62817937
原文节选
第八条（节选）　居民委员会应当协助街道办事处做好城市综合管理工作，
协助职责核对
-/
def check_3af3303b7a9b_8 : Rule := ⟨"居民委员会", .assistance, "协助", "街道办事处做好城市综合管理工作"⟩
theorem rule_3af3303b7a9b_8 (e : Evidence) :
    review check_3af3303b7a9b_8 e = .met ↔ fulfilled check_3af3303b7a9b_8 e :=
  met_iff check_3af3303b7a9b_8 e
example : tests check_3af3303b7a9b_8 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《武汉市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c62817937
原文节选
第十一条（节选）　市、区人民政府应当加大城市基础设施和公共服务设施建设、维护以及城市综合管理工作投入力度，
加强工作力度核对
-/
def check_3af3303b7a9b_11 : Rule := ⟨"市、区人民政府", .strengthen, "加大", "城市基础设施和公共服务设施建设、维护以及城市综合管理工作投入力度"⟩
theorem rule_3af3303b7a9b_11 (e : Evidence) :
    review check_3af3303b7a9b_11 e = .met ↔ fulfilled check_3af3303b7a9b_11 e :=
  met_iff check_3af3303b7a9b_11 e
example : tests check_3af3303b7a9b_11 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《武汉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478e4d140779
原文节选
第三条（节选）　市、区人民政府（含武汉东湖新技术开发区、武汉长江新区、武汉经济技术开发区、武汉市东湖生态旅游风景区管理委员会，下同）应当加强对城市绿化工作的领导，
加强工作力度核对
-/
def check_141d63126827_3 : Rule := ⟨"市、区人民政府（含武汉东湖新技术开发区、武汉长江新区、武汉经济技术开发区、武汉市东湖生态旅游风景区管理委员会，下同）", .strengthen, "加强", "对城市绿化工作的领导"⟩
theorem rule_141d63126827_3 (e : Evidence) :
    review check_141d63126827_3 e = .met ↔ fulfilled check_141d63126827_3 e :=
  met_iff check_141d63126827_3 e
example : tests check_141d63126827_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《武汉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478e4d140779
原文节选
第三十六条（节选）　山体地表植被被破坏的，所在地的区人民政府应当组织植树绿化，
组织职责核对
-/
def check_141d63126827_36 : Rule := ⟨"山体地表植被被破坏的，所在地的区人民政府", .coordination, "组织", "植树绿化"⟩
theorem rule_141d63126827_36 (e : Evidence) :
    review check_141d63126827_36 e = .met ↔ fulfilled check_141d63126827_36 e :=
  met_iff check_141d63126827_36 e
example : tests check_141d63126827_36 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《武汉市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478e0a2479a5
原文节选
第二十五条（节选）　物业管理单位、房屋产权单位和用水户应当加强对内部供水管网、用水设施设备和器具的维护管理，
加强工作力度核对
-/
def check_6282b8a740fe_25 : Rule := ⟨"物业管理单位、房屋产权单位和用水户", .strengthen, "加强", "对内部供水管网、用水设施设备和器具的维护管理"⟩
theorem rule_6282b8a740fe_25 (e : Evidence) :
    review check_6282b8a740fe_25 e = .met ↔ fulfilled check_6282b8a740fe_25 e :=
  met_iff check_6282b8a740fe_25 e
example : tests check_6282b8a740fe_25 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《武汉市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffea7616561
原文节选
第十八条（节选）　对跨行政区域、跨部门、跨行业的纠纷，负有纠纷化解职责的国家机关和社会组织应当加强协调配合和工作联动，
加强工作力度核对
-/
def check_a15f76180be2_18 : Rule := ⟨"对跨行政区域、跨部门、跨行业的纠纷，负有纠纷化解职责的国家机关和社会组织", .strengthen, "加强", "协调配合和工作联动"⟩
theorem rule_a15f76180be2_18 (e : Evidence) :
    review check_a15f76180be2_18 e = .met ↔ fulfilled check_a15f76180be2_18 e :=
  met_iff check_a15f76180be2_18 e
example : tests check_a15f76180be2_18 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《武汉市宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286af805297c
原文节选
第八条（节选）　宗教团体在坚持其宗旨，按照各自章程开展活动的同时，应当协助政府贯彻执行有关宗教的法律、法规；
协助职责核对
-/
def check_95f689ff31a6_8 : Rule := ⟨"宗教团体在坚持其宗旨，按照各自章程开展活动的同时，", .assistance, "协助", "政府贯彻执行有关宗教的法律、法规"⟩
theorem rule_95f689ff31a6_8 (e : Evidence) :
    review check_95f689ff31a6_8 e = .met ↔ fulfilled check_95f689ff31a6_8 e :=
  met_iff check_95f689ff31a6_8 e
example : tests check_95f689ff31a6_8 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《武汉市实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cd57a7948
原文节选
第六条（节选）　报刊、广播、电视、网络等新闻媒体应当加强发展循环经济的宣传报道，
加强工作力度核对
-/
def check_f13be06f7fe1_6 : Rule := ⟨"报刊、广播、电视、网络等新闻媒体", .strengthen, "加强", "发展循环经济的宣传报道"⟩
theorem rule_f13be06f7fe1_6 (e : Evidence) :
    review check_f13be06f7fe1_6 e = .met ↔ fulfilled check_f13be06f7fe1_6 e :=
  met_iff check_f13be06f7fe1_6 e
example : tests check_f13be06f7fe1_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《武汉市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830004f12531d
原文节选
第七条（节选）　制定法规、规章和公共政策，对涉及残疾人权益和残疾人事业的重大问题，应当听取残疾人和残疾人组织的意见。
听取职责核对
-/
def check_088f7da97324_7 : Rule := ⟨"制定法规、规章和公共政策，对涉及残疾人权益和残疾人事业的重大问题，", .procedure, "听取", "残疾人和残疾人组织的意见"⟩
theorem rule_088f7da97324_7 (e : Evidence) :
    review check_088f7da97324_7 e = .met ↔ fulfilled check_088f7da97324_7 e :=
  met_iff check_088f7da97324_7 e
example : tests check_088f7da97324_7 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《武汉市工会审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804f0f04699
原文节选
第十五条（节选）　各级工会应当支持经审会加强经审工作的规范化建设，
支持职责核对
-/
def check_c6bac84f89d1_15 : Rule := ⟨"各级工会", .assistance, "支持", "经审会加强经审工作的规范化建设"⟩
theorem rule_c6bac84f89d1_15 (e : Evidence) :
    review check_c6bac84f89d1_15 e = .met ↔ fulfilled check_c6bac84f89d1_15 e :=
  met_iff check_c6bac84f89d1_15 e
example : tests check_c6bac84f89d1_15 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《武汉市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fb00b501e
原文节选
第二十七条（节选）　工会应当组织离开工作岗位的会员参加工会活动，
组织职责核对
-/
def check_045fd4103b9f_27 : Rule := ⟨"工会", .coordination, "组织", "离开工作岗位的会员参加工会活动"⟩
theorem rule_045fd4103b9f_27 (e : Evidence) :
    review check_045fd4103b9f_27 e = .met ↔ fulfilled check_045fd4103b9f_27 e :=
  met_iff check_045fd4103b9f_27 e
example : tests check_045fd4103b9f_27 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《武汉市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bfd1dbb7ffa
原文节选
第二十四条（节选）　市、区人民政府应当推动府澴河流域工业项目进入工业集聚区，
推动职责核对
-/
def check_adeab8e113c9_24 : Rule := ⟨"市、区人民政府", .promotion, "推动", "府澴河流域工业项目进入工业集聚区"⟩
theorem rule_adeab8e113c9_24 (e : Evidence) :
    review check_adeab8e113c9_24 e = .met ↔ fulfilled check_adeab8e113c9_24 e :=
  met_iff check_adeab8e113c9_24 e
example : tests check_adeab8e113c9_24 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《武汉市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bfd1dbb7ffa
原文节选
第三十六条（节选）　市、区人民政府应当统筹生态清洁小流域建设，
统筹职责核对
-/
def check_adeab8e113c9_36 : Rule := ⟨"市、区人民政府", .coordination, "统筹", "生态清洁小流域建设"⟩
theorem rule_adeab8e113c9_36 (e : Evidence) :
    review check_adeab8e113c9_36 e = .met ↔ fulfilled check_adeab8e113c9_36 e :=
  met_iff check_adeab8e113c9_36 e
example : tests check_adeab8e113c9_36 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《武汉市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280abda64bf2
原文节选
第三条（节选）　市、区人民政府（包括开发区、风景区、化工区管委会，下同）应当加强对房屋安全管理工作的领导，
加强工作力度核对
-/
def check_de65460be91e_3 : Rule := ⟨"市、区人民政府（包括开发区、风景区、化工区管委会，下同）", .strengthen, "加强", "对房屋安全管理工作的领导"⟩
theorem rule_de65460be91e_3 (e : Evidence) :
    review check_de65460be91e_3 e = .met ↔ fulfilled check_de65460be91e_3 e :=
  met_iff check_de65460be91e_3 e
example : tests check_de65460be91e_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《武汉市托育服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191e96a31df4e95
原文节选
第八条（节选）　工会应当支持用人单位为职工提供福利性托育服务。
支持职责核对
-/
def check_a361da0f0272_8 : Rule := ⟨"工会", .assistance, "支持", "用人单位为职工提供福利性托育服务"⟩
theorem rule_a361da0f0272_8 (e : Evidence) :
    review check_a361da0f0272_8 e = .met ↔ fulfilled check_a361da0f0272_8 e :=
  met_iff check_a361da0f0272_8 e
example : tests check_a361da0f0272_8 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《武汉市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc0182236e6f8926a6
原文节选
第十五条（节选）　依法成立的技术市场各类同业协会应当加强对会员的职业道德教育、行为规范和执业技能培训等自律性管理，
加强工作力度核对
-/
def check_95c40482375e_15 : Rule := ⟨"依法成立的技术市场各类同业协会", .strengthen, "加强", "对会员的职业道德教育、行为规范和执业技能培训等自律性管理"⟩
theorem rule_95c40482375e_15 (e : Evidence) :
    review check_95c40482375e_15 e = .met ↔ fulfilled check_95c40482375e_15 e :=
  met_iff check_95c40482375e_15 e
example : tests check_95c40482375e_15 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《武汉市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc0182236e6f8926a6
原文节选
第十八条（节选）　市、区人民政府及其科学技术行政部门应当支持组织技术交易会、技术洽谈会、技术信息发布会、技术交易招标会等活动，
支持职责核对
-/
def check_95c40482375e_18 : Rule := ⟨"市、区人民政府及其科学技术行政部门", .assistance, "支持", "组织技术交易会、技术洽谈会、技术信息发布会、技术交易招标会等活动"⟩
theorem rule_95c40482375e_18 (e : Evidence) :
    review check_95c40482375e_18 e = .met ↔ fulfilled check_95c40482375e_18 e :=
  met_iff check_95c40482375e_18 e
example : tests check_95c40482375e_18 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《武汉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc018223741e5926df
原文节选
第四十一条（节选）　报纸、广播、电视、网络等公共媒体应当加强对不文明行为的舆论监督。
加强工作力度核对
-/
def check_5d0326d43d71_41 : Rule := ⟨"报纸、广播、电视、网络等公共媒体", .strengthen, "加强", "对不文明行为的舆论监督"⟩
theorem rule_5d0326d43d71_41 (e : Evidence) :
    review check_5d0326d43d71_41 e = .met ↔ fulfilled check_5d0326d43d71_41 e :=
  met_iff check_5d0326d43d71_41 e
example : tests check_5d0326d43d71_41 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《武汉市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019487a8b5db616c
原文节选
第十一条（节选）　市、区人民政府应当支持建设符合需求的智能网联汽车产业园，
支持职责核对
-/
def check_b436d893e56e_11 : Rule := ⟨"市、区人民政府", .assistance, "支持", "建设符合需求的智能网联汽车产业园"⟩
theorem rule_b436d893e56e_11 (e : Evidence) :
    review check_b436d893e56e_11 e = .met ↔ fulfilled check_b436d893e56e_11 e :=
  met_iff check_b436d893e56e_11 e
example : tests check_b436d893e56e_11 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《武汉市森林资源管理办法》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830001feb531c
原文节选
第二十二条（节选）　市、区、乡镇应当加强苗圃的规划、建设和管理，
加强工作力度核对
-/
def check_5119c85ef7da_22 : Rule := ⟨"市、区、乡镇", .strengthen, "加强", "苗圃的规划、建设和管理"⟩
theorem rule_5119c85ef7da_22 (e : Evidence) :
    review check_5119c85ef7da_22 e = .met ↔ fulfilled check_5119c85ef7da_22 e :=
  met_iff check_5119c85ef7da_22 e
example : tests check_5119c85ef7da_22 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《武汉市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff8f345317
原文节选
第四条（节选）　市、区人民政府（含武汉东湖新技术开发区、武汉长江新区、武汉经济技术开发区、武汉市东湖生态旅游风景区管理委员会，下同）应当加强对气象灾害防御工作的组织领导，
加强工作力度核对
-/
def check_319b0441d5e1_4 : Rule := ⟨"市、区人民政府（含武汉东湖新技术开发区、武汉长江新区、武汉经济技术开发区、武汉市东湖生态旅游风景区管理委员会，下同）", .strengthen, "加强", "对气象灾害防御工作的组织领导"⟩
theorem rule_319b0441d5e1_4 (e : Evidence) :
    review check_319b0441d5e1_4 e = .met ↔ fulfilled check_319b0441d5e1_4 e :=
  met_iff check_319b0441d5e1_4 e
example : tests check_319b0441d5e1_4 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《武汉市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff8f345317
原文节选
第六条（节选）　居民（村民）委员会应当协助做好气象灾害防御工作。
协助职责核对
-/
def check_319b0441d5e1_6 : Rule := ⟨"居民（村民）委员会", .assistance, "协助", "做好气象灾害防御工作"⟩
theorem rule_319b0441d5e1_6 (e : Evidence) :
    review check_319b0441d5e1_6 e = .met ↔ fulfilled check_319b0441d5e1_6 e :=
  met_iff check_319b0441d5e1_6 e
example : tests check_319b0441d5e1_6 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《武汉市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff8f345317
原文节选
第十四条（节选）　根据气象主管机构提供的暴雨天气预测信息，水务、水文部门应当组织实施江河湖库和水利工程调度，
组织实施职责核对
-/
def check_319b0441d5e1_14 : Rule := ⟨"根据气象主管机构提供的暴雨天气预测信息，水务、水文部门", .combined, "组织实施", "江河湖库和水利工程调度"⟩
theorem rule_319b0441d5e1_14 (e : Evidence) :
    review check_319b0441d5e1_14 e = .met ↔ fulfilled check_319b0441d5e1_14 e :=
  met_iff check_319b0441d5e1_14 e
example : tests check_319b0441d5e1_14 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《武汉市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff8f345317
原文节选
第十五条（节选）　根据气象主管机构提供的大雾、霾天气预测信息，市、区人民政府及相关部门应当加强对大气污染物排放的控制和管理，
加强工作力度核对
-/
def check_319b0441d5e1_15 : Rule := ⟨"根据气象主管机构提供的大雾、霾天气预测信息，市、区人民政府及相关部门", .strengthen, "加强", "对大气污染物排放的控制和管理"⟩
theorem rule_319b0441d5e1_15 (e : Evidence) :
    review check_319b0441d5e1_15 e = .met ↔ fulfilled check_319b0441d5e1_15 e :=
  met_iff check_319b0441d5e1_15 e
example : tests check_319b0441d5e1_15 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《武汉市汉剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b116ff51bf0
原文节选
第五条（节选）　市、区人民政府（含武汉东湖新技术开发区、武汉长江新区、武汉经济技术开发区、武汉市东湖生态旅游风景区管理委员会，下同）应当加强对汉剧保护传承工作的领导，
加强工作力度核对
-/
def check_2113465f2545_5 : Rule := ⟨"市、区人民政府（含武汉东湖新技术开发区、武汉长江新区、武汉经济技术开发区、武汉市东湖生态旅游风景区管理委员会，下同）", .strengthen, "加强", "对汉剧保护传承工作的领导"⟩
theorem rule_2113465f2545_5 (e : Evidence) :
    review check_2113465f2545_5 e = .met ↔ fulfilled check_2113465f2545_5 e :=
  met_iff check_2113465f2545_5 e
example : tests check_2113465f2545_5 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《武汉市爱国卫生促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e9af27201
原文节选
第十条（节选）　市、区爱卫会应当加强爱国卫生信息化建设，
加强工作力度核对
-/
def check_bdb807bda002_10 : Rule := ⟨"市、区爱卫会", .strengthen, "加强", "爱国卫生信息化建设"⟩
theorem rule_bdb807bda002_10 (e : Evidence) :
    review check_bdb807bda002_10 e = .met ↔ fulfilled check_bdb807bda002_10 e :=
  met_iff check_bdb807bda002_10 e
example : tests check_bdb807bda002_10 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《武汉市爱国卫生促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e9af27201
原文节选
第十七条（节选）　市、区发展改革、农业、环保等部门应当支持农村能源建设，
支持职责核对
-/
def check_bdb807bda002_17 : Rule := ⟨"市、区发展改革、农业、环保等部门", .assistance, "支持", "农村能源建设"⟩
theorem rule_bdb807bda002_17 (e : Evidence) :
    review check_bdb807bda002_17 e = .met ↔ fulfilled check_bdb807bda002_17 e :=
  met_iff check_bdb807bda002_17 e
example : tests check_bdb807bda002_17 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《武汉市爱国卫生促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e9af27201
原文节选
第三十四条（节选）　市、区爱卫会应当组织对爱国卫生工作进行年度评估，
组织职责核对
-/
def check_bdb807bda002_34 : Rule := ⟨"市、区爱卫会", .coordination, "组织", "对爱国卫生工作进行年度评估"⟩
theorem rule_bdb807bda002_34 (e : Evidence) :
    review check_bdb807bda002_34 e = .met ↔ fulfilled check_bdb807bda002_34 e :=
  met_iff check_bdb807bda002_34 e
example : tests check_bdb807bda002_34 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《武汉市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e1b239cac21bb
原文节选
第三条（节选）　市、区人民政府（含武汉东湖新技术开发区、武汉长江新区、武汉经济技术开发区、武汉市东湖生态旅游风景区管理委员会，下同）应当加强对知识产权促进和保护工作的领导，
加强工作力度核对
-/
def check_be4e22bd5afe_3 : Rule := ⟨"市、区人民政府（含武汉东湖新技术开发区、武汉长江新区、武汉经济技术开发区、武汉市东湖生态旅游风景区管理委员会，下同）", .strengthen, "加强", "对知识产权促进和保护工作的领导"⟩
theorem rule_be4e22bd5afe_3 (e : Evidence) :
    review check_be4e22bd5afe_3 e = .met ↔ fulfilled check_be4e22bd5afe_3 e :=
  met_iff check_be4e22bd5afe_3 e
example : tests check_be4e22bd5afe_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《武汉市街道办事处条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016402f578e57272
原文节选
第十六条（节选）　市、区人民政府及其有关部门在制定社区（村）建设规划、公共服务设施建设规划和旧城改造规划，作出涉及街道办事处辖区内多数居民（村民）利益的重大决策之前，应当征求街道办事处的意见，
征求职责核对
-/
def check_c6903295ebfb_16 : Rule := ⟨"市、区人民政府及其有关部门在制定社区（村）建设规划、公共服务设施建设规划和旧城改造规划，作出涉及街道办事处辖区内多数居民（村民）利益的重大决策之前，", .procedure, "征求", "街道办事处的意见"⟩
theorem rule_c6903295ebfb_16 (e : Evidence) :
    review check_c6903295ebfb_16 e = .met ↔ fulfilled check_c6903295ebfb_16 e :=
  met_iff check_c6903295ebfb_16 e
example : tests check_c6903295ebfb_16 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《武汉市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982ffee9b7507a
原文节选
第十九条（节选）　轨道交通规划与建设应当统筹考虑周边建（构）筑物连通需求，
统筹职责核对
-/
def check_172e9ad8f38b_19 : Rule := ⟨"轨道交通规划与建设", .coordination, "统筹", "考虑周边建（构）筑物连通需求"⟩
theorem rule_172e9ad8f38b_19 (e : Evidence) :
    review check_172e9ad8f38b_19 e = .met ↔ fulfilled check_172e9ad8f38b_19 e :=
  met_iff check_172e9ad8f38b_19 e
example : tests check_172e9ad8f38b_19 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《武汉市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982ffee9b7507a
原文节选
第四十一条（节选）　乘客应当配合轨道交通运营单位的工作人员查验乘车凭证。
配合职责核对
-/
def check_172e9ad8f38b_41 : Rule := ⟨"乘客", .assistance, "配合", "轨道交通运营单位的工作人员查验乘车凭证"⟩
theorem rule_172e9ad8f38b_41 (e : Evidence) :
    review check_172e9ad8f38b_41 e = .met ↔ fulfilled check_172e9ad8f38b_41 e :=
  met_iff check_172e9ad8f38b_41 e
example : tests check_172e9ad8f38b_41 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《武汉市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a55644baf
原文节选
第四条（节选）　市、区人民政府（包括开发区、风景区、化工区管委会，下同）应当加强对本辖区内非物质文化遗产保护、传承、利用和发展工作的领导，
加强工作力度核对
-/
def check_4d444733aee1_4 : Rule := ⟨"市、区人民政府（包括开发区、风景区、化工区管委会，下同）", .strengthen, "加强", "对本辖区内非物质文化遗产保护、传承、利用和发展工作的领导"⟩
theorem rule_4d444733aee1_4 (e : Evidence) :
    review check_4d444733aee1_4 e = .met ↔ fulfilled check_4d444733aee1_4 e :=
  met_iff check_4d444733aee1_4 e
example : tests check_4d444733aee1_4 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《武汉市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a55644baf
原文节选
第十一条（节选）　对列入名录的非物质文化遗产代表性项目，文化主管部门应当组织落实项目保护规划。
组织职责核对
-/
def check_4d444733aee1_11 : Rule := ⟨"对列入名录的非物质文化遗产代表性项目，文化主管部门", .coordination, "组织", "落实项目保护规划"⟩
theorem rule_4d444733aee1_11 (e : Evidence) :
    review check_4d444733aee1_11 e = .met ↔ fulfilled check_4d444733aee1_11 e :=
  met_iff check_4d444733aee1_11 e
example : tests check_4d444733aee1_11 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《武汉市鼓励和保护台湾同胞投资办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804915c4630
原文节选
第二十四条（节选）　市、区人民政府应当组织有关部门建立信息平台，
组织职责核对
-/
def check_22888001b60e_24 : Rule := ⟨"市、区人民政府", .coordination, "组织", "有关部门建立信息平台"⟩
theorem rule_22888001b60e_24 (e : Evidence) :
    review check_22888001b60e_24 e = .met ↔ fulfilled check_22888001b60e_24 e :=
  met_iff check_22888001b60e_24 e
example : tests check_22888001b60e_24 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
