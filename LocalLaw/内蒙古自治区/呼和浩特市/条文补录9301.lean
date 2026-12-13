import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《呼和浩特市人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701854248df5f0f94
原文节选
第九条（节选）　常务委员会召集市人民代表大会会议，并做好下列工作：（一）决定召开市人民代表大会日期；（二）提出会议议程草案；（三）提出主席团和秘书长名单草案；（四）提出议案审查委员会组成人员名单草案；（五）提出大会副秘书长人选；（六）提出会议日程草案；（七）决定列席人员名单；（八）会议的其他准备事项。
按项核对列明工作
-/
def check_1e6d29cf4ee6_9 : Rule :=
  ⟨"常务委员会召集市人民代表大会会议，并做好下列工作：", .task, ["决定召开市人民代表大会日期", "提出会议议程草案", "提出主席团和秘书长名单草案", "提出议案审查委员会组成人员名单草案", "提出大会副秘书长人选", "提出会议日程草案", "决定列席人员名单", "会议的其他准备事项"]⟩
theorem rule_1e6d29cf4ee6_9 (i : Nat) (e : Evidence) :
    review check_1e6d29cf4ee6_9 i e = positive check_1e6d29cf4ee6_9.mode ↔
    e.scope check_1e6d29cf4ee6_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1e6d29cf4ee6_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1e6d29cf4ee6_9 i e
example : tests check_1e6d29cf4ee6_9 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .notMatched, .notMatched, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《呼和浩特市人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701854248df5f0f94
原文节选
第十六条（节选）　常务委员会决定下列任免事项：（一）在市人民代表大会闭会期间，根据主任会议提名，可以任免专门委员会的个别副主任委员、部分委员；（二）根据常务委员会主任会议提名，任免常务委员会副秘书长、办公室主任、副主任、工作委员会主任、副主任；（三）根据市长的提名，决定市人民政府秘书长、委员会主任、局长的任免，报上一级人民政府备案；（四）根据市监察委员会主任的提名，任免市监察委员会副主任、委员；（五）按照人民法院组织法的规定，任免市中级人民法院副院长、庭长、副庭长、审判委员会委员、审判员；（六）按照人民检察院组织法的规定，任免市人民检察院副检察长、检察委员会委员、检察员，批准任免旗、县、区人民检察院检察长。
按项核对审议与决定事项
-/
def check_1e6d29cf4ee6_16 : Rule :=
  ⟨"常务委员会决定下列任免事项：", .agenda, ["在市人民代表大会闭会期间，根据主任会议提名，可以任免专门委员会的个别副主任委员、部分委员", "根据常务委员会主任会议提名，任免常务委员会副秘书长、办公室主任、副主任、工作委员会主任、副主任", "根据市长的提名，决定市人民政府秘书长、委员会主任、局长的任免，报上一级人民政府备案", "根据市监察委员会主任的提名，任免市监察委员会副主任、委员", "按照人民法院组织法的规定，任免市中级人民法院副院长、庭长、副庭长、审判委员会委员、审判员", "按照人民检察院组织法的规定，任免市人民检察院副检察长、检察委员会委员、检察员，批准任免旗、县、区人民检察院检察长"]⟩
theorem rule_1e6d29cf4ee6_16 (i : Nat) (e : Evidence) :
    review check_1e6d29cf4ee6_16 i e = positive check_1e6d29cf4ee6_16.mode ↔
    e.scope check_1e6d29cf4ee6_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1e6d29cf4ee6_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1e6d29cf4ee6_16 i e
example : tests check_1e6d29cf4ee6_16 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《呼和浩特市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f51f2093514ee
原文节选
第四条（节选）　下列重大事项应当提请市人大常委会审议，并作出相应的决议或者决定：（一）保证宪法、法律、法规、上级人民代表大会及其常务委员会和本级人民代表大会的决议、决定在本市贯彻执行的重大措施；（二）国民经济和社会发展五年规划纲要、计划的调整方案，本级预算的调整方案；（三）国民经济和社会发展五年规划纲要实施情况的中期评估；（四）教育、科学、文化、卫生等事业发展的重大改革措施；（五）涉及人口、资源和环境保护等可持续发展方面的重大措施；（六）确定全市性节日、纪念日和市标、市树、市花等标志；（七）与国外缔结友好城市；（八）决定授予或者撤销地方的荣誉称号；（九）市人民检察院检察长因不同意检察委员会多数人的意见而报请市人大常委会决定的重大事项；（十）法律、法规规定或者市人民代表大会及其常务委员会认为需要由市人大常委会决定的其他重大事项。
按项核对办理要求
-/
def check_ae071b282b93_4 : Rule :=
  ⟨"下列重大事项应当提请市人大常委会审议，并作出相应的决议或者决定：", .duty, ["保证宪法、法律、法规、上级人民代表大会及其常务委员会和本级人民代表大会的决议、决定在本市贯彻执行的重大措施", "国民经济和社会发展五年规划纲要、计划的调整方案，本级预算的调整方案", "国民经济和社会发展五年规划纲要实施情况的中期评估", "教育、科学、文化、卫生等事业发展的重大改革措施", "涉及人口、资源和环境保护等可持续发展方面的重大措施", "确定全市性节日、纪念日和市标、市树、市花等标志", "与国外缔结友好城市", "决定授予或者撤销地方的荣誉称号", "市人民检察院检察长因不同意检察委员会多数人的意见而报请市人大常委会决定的重大事项", "法律、法规规定或者市人民代表大会及其常务委员会认为需要由市人大常委会决定的其他重大事项"]⟩
theorem rule_ae071b282b93_4 (i : Nat) (e : Evidence) :
    review check_ae071b282b93_4 i e = positive check_ae071b282b93_4.mode ↔
    e.scope check_ae071b282b93_4.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ae071b282b93_4 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ae071b282b93_4 i e
example : tests check_ae071b282b93_4 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《呼和浩特市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f51f2093514ee
原文节选
第六条（节选）　下列重大事项应当报市人大常委会备案：（一）市人民政府工作部门的设立、增加、减少或者合并情况；（二）城市的控制性详细规划；（三）法律、法规规定或者市人大常委会认为需要备案的其他重大事项。
按项核对办理要求
-/
def check_ae071b282b93_6 : Rule :=
  ⟨"下列重大事项应当报市人大常委会备案：", .duty, ["市人民政府工作部门的设立、增加、减少或者合并情况", "城市的控制性详细规划", "法律、法规规定或者市人大常委会认为需要备案的其他重大事项"]⟩
theorem rule_ae071b282b93_6 (i : Nat) (e : Evidence) :
    review check_ae071b282b93_6 i e = positive check_ae071b282b93_6.mode ↔
    e.scope check_ae071b282b93_6.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ae071b282b93_6 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ae071b282b93_6 i e
example : tests check_ae071b282b93_6 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《呼和浩特市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc9bbbe25258
原文节选
第八条（节选）　市人民代表大会预备会议审议决定以下事项：（一）通过市人民代表大会会议议程；（二）选举市人民代表大会主席团和秘书长；（三）决定市人民代表大会会议其他准备事项。
按项核对审议与决定事项
-/
def check_c55ad1cb84af_8 : Rule :=
  ⟨"市人民代表大会预备会议审议决定以下事项：", .agenda, ["通过市人民代表大会会议议程", "选举市人民代表大会主席团和秘书长", "决定市人民代表大会会议其他准备事项"]⟩
theorem rule_c55ad1cb84af_8 (i : Nat) (e : Evidence) :
    review check_c55ad1cb84af_8 i e = positive check_c55ad1cb84af_8.mode ↔
    e.scope check_c55ad1cb84af_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c55ad1cb84af_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c55ad1cb84af_8 i e
example : tests check_c55ad1cb84af_8 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《呼和浩特市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc9bbbe25258
原文节选
第十三条（节选）　市人民代表大会常务委员会在市人民代表大会会议举行前，进行下列准备工作：（一）决定召开市人民代表大会日期；（二）提出会议议程草案；（三）提出主席团和秘书长名单草案；（四）提出大会副秘书长人选；（五）提出会议日程草案；（六）决定列席人员名单；（七）会议的其他准备事项。
按项核对列明工作
-/
def check_c55ad1cb84af_13 : Rule :=
  ⟨"市人民代表大会常务委员会在市人民代表大会会议举行前，进行下列准备工作：", .task, ["决定召开市人民代表大会日期", "提出会议议程草案", "提出主席团和秘书长名单草案", "提出大会副秘书长人选", "提出会议日程草案", "决定列席人员名单", "会议的其他准备事项"]⟩
theorem rule_c55ad1cb84af_13 (i : Nat) (e : Evidence) :
    review check_c55ad1cb84af_13 i e = positive check_c55ad1cb84af_13.mode ↔
    e.scope check_c55ad1cb84af_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c55ad1cb84af_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c55ad1cb84af_13 i e
example : tests check_c55ad1cb84af_13 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .notMatched, .notMatched, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《呼和浩特市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc9bbbe25258
原文节选
第十八条（节选）　主席团会议讨论、决定以下事项：（一）通过会议日程；（二）决定大会副秘书长人选；（三）决定会议期间代表提出议案的截止日期；（四）决定主席团和全体会议表决方式；（五）讨论选举事项，提出会议选举的办法草案；（六）决定大会有关专门委员会的审查报告；（七）讨论各项决议草案；（八）讨论、决定议案、质询案、罢免案；（九）需要讨论、决定的其他事项。
按项核对审议与决定事项
-/
def check_c55ad1cb84af_18 : Rule :=
  ⟨"主席团会议讨论、决定以下事项：", .agenda, ["通过会议日程", "决定大会副秘书长人选", "决定会议期间代表提出议案的截止日期", "决定主席团和全体会议表决方式", "讨论选举事项，提出会议选举的办法草案", "决定大会有关专门委员会的审查报告", "讨论各项决议草案", "讨论、决定议案、质询案、罢免案", "需要讨论、决定的其他事项"]⟩
theorem rule_c55ad1cb84af_18 (i : Nat) (e : Evidence) :
    review check_c55ad1cb84af_18 i e = positive check_c55ad1cb84af_18.mode ↔
    e.scope check_c55ad1cb84af_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c55ad1cb84af_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c55ad1cb84af_18 i e
example : tests check_c55ad1cb84af_18 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《呼和浩特市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48d5a825687d
原文节选
第八条（节选）　公路用地范围按照以下标准确定：（一）公路路堤两侧排水沟外边缘（无排水沟时为路堤或者护坡道坡脚）以外，或者路堑坡顶截水沟外边缘（无截水沟时为坡顶）以外不少于一米范围内的土地；（二）实际征收土地超过上述规定的，其用地范围以实际征收土地范围为准。
按项核对办理规定
-/
def check_36fb88c595ba_8 : Rule :=
  ⟨"公路用地范围按照以下标准确定：", .standard, ["公路路堤两侧排水沟外边缘（无排水沟时为路堤或者护坡道坡脚）以外，或者路堑坡顶截水沟外边缘（无截水沟时为坡顶）以外不少于一米范围内的土地", "实际征收土地超过上述规定的，其用地范围以实际征收土地范围为准"]⟩
theorem rule_36fb88c595ba_8 (i : Nat) (e : Evidence) :
    review check_36fb88c595ba_8 i e = positive check_36fb88c595ba_8.mode ↔
    e.scope check_36fb88c595ba_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_36fb88c595ba_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_36fb88c595ba_8 i e
example : tests check_36fb88c595ba_8 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《呼和浩特市再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2d7212e9264d
原文节选
第十四条（节选）　在再生水供水区域内，下列用水应当优先使用再生水：（一）发电、冷却、洗涤、集中供热等工业用水；（二）景观水体、河道补水、林草培育、城镇绿化、湿地等生态环境用水；（三）道路喷洒、车辆清洗、建筑施工、公厕冲洗和其他市政用水；（四）其他适宜使用再生水的。
按项核对办理要求
-/
def check_f939f8f6d0f4_14 : Rule :=
  ⟨"在再生水供水区域内，下列用水应当优先使用再生水：", .duty, ["发电、冷却、洗涤、集中供热等工业用水", "景观水体、河道补水、林草培育、城镇绿化、湿地等生态环境用水", "道路喷洒、车辆清洗、建筑施工、公厕冲洗和其他市政用水", "其他适宜使用再生水的"]⟩
theorem rule_f939f8f6d0f4_14 (i : Nat) (e : Evidence) :
    review check_f939f8f6d0f4_14 i e = positive check_f939f8f6d0f4_14.mode ↔
    e.scope check_f939f8f6d0f4_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f939f8f6d0f4_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f939f8f6d0f4_14 i e
example : tests check_f939f8f6d0f4_14 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《呼和浩特市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8d0951f2297
原文节选
第十一条（节选）　古树按照下列规定实行分级保护：（一）树龄在五百年以上的古树，实行一级保护；（二）树龄在三百年以上不满五百年的古树，实行二级保护；（三）树龄在一百年以上不满三百年的古树，实行三级保护。
按项核对办理规定
-/
def check_0f193815e908_11 : Rule :=
  ⟨"古树按照下列规定实行分级保护：", .standard, ["树龄在五百年以上的古树，实行一级保护", "树龄在三百年以上不满五百年的古树，实行二级保护", "树龄在一百年以上不满三百年的古树，实行三级保护"]⟩
theorem rule_0f193815e908_11 (i : Nat) (e : Evidence) :
    review check_0f193815e908_11 i e = positive check_0f193815e908_11.mode ↔
    e.scope check_0f193815e908_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0f193815e908_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0f193815e908_11 i e
example : tests check_0f193815e908_11 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《呼和浩特市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f93c5268159e7
原文节选
第十九条（节选）　下列范围应当使用标准地名：（一）机关、团体、企业、事业单位印章及其制发的公文、证件；（二）涉外文件和对外协定；（三）地名标志和公共场所、公共设施的地名标识；（四）报刊、广播、电视、网络等媒体报道；（五）地图和地名出版物；（六）涉及地名的各类广告、牌匾、公共交通站牌等；（七）法律、法规规定应当使用标准地名的其他范围。
按项核对办理要求
-/
def check_9eac690d36ba_19 : Rule :=
  ⟨"下列范围应当使用标准地名：", .duty, ["机关、团体、企业、事业单位印章及其制发的公文、证件", "涉外文件和对外协定", "地名标志和公共场所、公共设施的地名标识", "报刊、广播、电视、网络等媒体报道", "地图和地名出版物", "涉及地名的各类广告、牌匾、公共交通站牌等", "法律、法规规定应当使用标准地名的其他范围"]⟩
theorem rule_9eac690d36ba_19 (i : Nat) (e : Evidence) :
    review check_9eac690d36ba_19 i e = positive check_9eac690d36ba_19.mode ↔
    e.scope check_9eac690d36ba_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9eac690d36ba_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9eac690d36ba_19 i e
example : tests check_9eac690d36ba_19 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《呼和浩特市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f751dd2d103fc
原文节选
第十三条（节选）　以下区域应当先行制定乡规划和村庄规划：（一）城市规划和镇规划确定的建设用地范围外，市、旗县人民政府确定需要编制规划的乡和村庄；（二）高等级公路、铁路沿线和机场周边的乡和村庄；（三）城市规划区、名胜古迹、生态保护区周边的乡和村庄。
按项核对办理要求
-/
def check_24cb41f81f3e_13 : Rule :=
  ⟨"以下区域应当先行制定乡规划和村庄规划：", .duty, ["城市规划和镇规划确定的建设用地范围外，市、旗县人民政府确定需要编制规划的乡和村庄", "高等级公路、铁路沿线和机场周边的乡和村庄", "城市规划区、名胜古迹、生态保护区周边的乡和村庄"]⟩
theorem rule_24cb41f81f3e_13 (i : Nat) (e : Evidence) :
    review check_24cb41f81f3e_13 i e = positive check_24cb41f81f3e_13.mode ↔
    e.scope check_24cb41f81f3e_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_24cb41f81f3e_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_24cb41f81f3e_13 i e
example : tests check_24cb41f81f3e_13 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《呼和浩特市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f751dd2d103fc
原文节选
第五十九条（节选）　修改控制性详细规划的，组织编制机关应当按照下列程序进行：（一）修改前应当组织专家进行评估论证，确定修改的必要性；（二）确定修改的，应当征求规划地段内利害关系人的意见；（三）组织编制机关根据评估论证意见和利害关系人的意见，形成修改控制性详细规划必要性和可行性的专题报告，报原审批机关审批；（四）经原审批机关批准后，方可组织编制单位进行规划编制。
按项核对办理要求
-/
def check_24cb41f81f3e_59 : Rule :=
  ⟨"修改控制性详细规划的，组织编制机关应当按照下列程序进行：", .duty, ["修改前应当组织专家进行评估论证，确定修改的必要性", "确定修改的，应当征求规划地段内利害关系人的意见", "组织编制机关根据评估论证意见和利害关系人的意见，形成修改控制性详细规划必要性和可行性的专题报告，报原审批机关审批", "经原审批机关批准后，方可组织编制单位进行规划编制"]⟩
theorem rule_24cb41f81f3e_59 (i : Nat) (e : Evidence) :
    review check_24cb41f81f3e_59 i e = positive check_24cb41f81f3e_59.mode ↔
    e.scope check_24cb41f81f3e_59.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_24cb41f81f3e_59 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_24cb41f81f3e_59 i e
example : tests check_24cb41f81f3e_59 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《呼和浩特市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf2e23b12409
原文节选
第三十三条（节选）　热用户逾期未交纳热费的，应当按照下列规定处理：（一）逾期未交纳热费的，应当按照供用热合同约定执行；（二）历年拖欠热费的热用户可以同供热单位签订补交协议，按期偿还所欠热费。
按项核对办理要求
-/
def check_56ef24c27cfe_33 : Rule :=
  ⟨"热用户逾期未交纳热费的，应当按照下列规定处理：", .duty, ["逾期未交纳热费的，应当按照供用热合同约定执行", "历年拖欠热费的热用户可以同供热单位签订补交协议，按期偿还所欠热费"]⟩
theorem rule_56ef24c27cfe_33 (i : Nat) (e : Evidence) :
    review check_56ef24c27cfe_33 i e = positive check_56ef24c27cfe_33.mode ↔
    e.scope check_56ef24c27cfe_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_56ef24c27cfe_33 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_56ef24c27cfe_33 i e
example : tests check_56ef24c27cfe_33 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《呼和浩特市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056be4e2f335a
原文节选
第二十条（节选）　已设定抵押权的房地产依法列入征收范围的，抵押当事人应当按照下列规定相应变更抵押合同：（一）实行产权调换补偿的，由抵押当事人以调换所得房地产重新设定抵押权；（二）实行作价补偿的，由抵押人将所得补偿金提存公证，作为抵押财产处理，或者由抵押当事人选择与原抵押物同等价值的房地产重新设定抵押权。
按项核对办理要求
-/
def check_fc7e751185bc_20 : Rule :=
  ⟨"已设定抵押权的房地产依法列入征收范围的，抵押当事人应当按照下列规定相应变更抵押合同：", .duty, ["实行产权调换补偿的，由抵押当事人以调换所得房地产重新设定抵押权", "实行作价补偿的，由抵押人将所得补偿金提存公证，作为抵押财产处理，或者由抵押当事人选择与原抵押物同等价值的房地产重新设定抵押权"]⟩
theorem rule_fc7e751185bc_20 (i : Nat) (e : Evidence) :
    review check_fc7e751185bc_20 i e = positive check_fc7e751185bc_20.mode ↔
    e.scope check_fc7e751185bc_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fc7e751185bc_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_fc7e751185bc_20 i e
example : tests check_fc7e751185bc_20 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《呼和浩特市大青山前坡生态保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169d7e42be56e82
原文节选
第二十条（节选）　土默特左旗、新城区、回民区、赛罕区人民政府应当采取下列措施，加强大青山前坡生态环境恢复治理:（一）制定生态恢复治理规划，对废弃矿山、开山采石点因地制宜进行修复治理;（二）开展矿山地质环境治理、植被恢复、水土保持、土地复垦等方面综合治理;（三）制定生态保护恢复治理优惠政策，加强宜林荒山荒地造林绿化，鼓励社会资本参与生态恢复治理。
按项核对办理要求
-/
def check_ccca55c5d98f_20 : Rule :=
  ⟨"土默特左旗、新城区、回民区、赛罕区人民政府应当采取下列措施，加强大青山前坡生态环境恢复治理:", .duty, ["制定生态恢复治理规划，对废弃矿山、开山采石点因地制宜进行修复治理", "开展矿山地质环境治理、植被恢复、水土保持、土地复垦等方面综合治理", "制定生态保护恢复治理优惠政策，加强宜林荒山荒地造林绿化，鼓励社会资本参与生态恢复治理"]⟩
theorem rule_ccca55c5d98f_20 (i : Nat) (e : Evidence) :
    review check_ccca55c5d98f_20 i e = positive check_ccca55c5d98f_20.mode ↔
    e.scope check_ccca55c5d98f_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ccca55c5d98f_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ccca55c5d98f_20 i e
example : tests check_ccca55c5d98f_20 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《呼和浩特市建设工程招标投标管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb0e6284259
原文节选
第十一条（节选）　建设工程招标应当按照下列程序进行：（一）编制招标文件；（二）发出招标公告或者投标邀请书；（三）接收投标文件；（四）组建评标委员会；（五）举行开标会议；（六）评标委员会评标；（七）招标人审查评标报告；（八）发布中标候选人公示；（九）发布中标结果公示；（十）发出中标通知书；（十一）签订合同。
按项核对办理要求
-/
def check_ec59706402f5_11 : Rule :=
  ⟨"建设工程招标应当按照下列程序进行：", .duty, ["编制招标文件", "发出招标公告或者投标邀请书", "接收投标文件", "组建评标委员会", "举行开标会议", "评标委员会评标", "招标人审查评标报告", "发布中标候选人公示", "发布中标结果公示", "发出中标通知书", "签订合同"]⟩
theorem rule_ec59706402f5_11 (i : Nat) (e : Evidence) :
    review check_ec59706402f5_11 i e = positive check_ec59706402f5_11.mode ↔
    e.scope check_ec59706402f5_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ec59706402f5_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ec59706402f5_11 i e
example : tests check_ec59706402f5_11 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《呼和浩特市建设工程招标投标管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb0e6284259
原文节选
第四十六条（节选）　住房和城乡建设行政主管部门进行监督检查、处理投诉和查处招标投标违法行为时，可以行使下列职权：（一）对招标人、投标人、招标代理机构、招标投标交易平台运营管理机构进行现场检查；（二）进入涉嫌违法行为发生场所调查取证；（三）调取、查阅、复制与招标项目有关的文件、资料；（四）询问参与招标投标活动的相关单位和人员，核实有关情况；（五）法律、法规规定的其他职权。
按项核对明列职责
-/
def check_ec59706402f5_46 : Rule :=
  ⟨"住房和城乡建设行政主管部门进行监督检查、处理投诉和查处招标投标违法行为时，可以行使下列职权：", .role, ["对招标人、投标人、招标代理机构、招标投标交易平台运营管理机构进行现场检查", "进入涉嫌违法行为发生场所调查取证", "调取、查阅、复制与招标项目有关的文件、资料", "询问参与招标投标活动的相关单位和人员，核实有关情况", "法律、法规规定的其他职权"]⟩
theorem rule_ec59706402f5_46 (i : Nat) (e : Evidence) :
    review check_ec59706402f5_46 i e = positive check_ec59706402f5_46.mode ↔
    e.scope check_ec59706402f5_46.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ec59706402f5_46 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ec59706402f5_46 i e
example : tests check_ec59706402f5_46 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .notMatched, .notMatched, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《呼和浩特市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e99e77004740
原文节选
第二十八条（节选）　解危费用的承担应当按照下列方式处理：（一）因超过房屋合理使用年限或者不当使用造成房屋险情的，由房屋使用安全责任人承担；（二）因施工、堆放、撞击等人为因素造成房屋险情的，由造成房屋险情的责任人承担；（三）在房屋合理使用年限内因工程质量原因造成房屋险情的，由建设单位或者其他相应责任单位承担；（四）因多种因素或者多次行为造成房屋结构损坏，能够确定责任大小的，按照责任大小承担。
按项核对办理要求
-/
def check_c6254c05db57_28 : Rule :=
  ⟨"解危费用的承担应当按照下列方式处理：", .duty, ["因超过房屋合理使用年限或者不当使用造成房屋险情的，由房屋使用安全责任人承担", "因施工、堆放、撞击等人为因素造成房屋险情的，由造成房屋险情的责任人承担", "在房屋合理使用年限内因工程质量原因造成房屋险情的，由建设单位或者其他相应责任单位承担", "因多种因素或者多次行为造成房屋结构损坏，能够确定责任大小的，按照责任大小承担"]⟩
theorem rule_c6254c05db57_28 (i : Nat) (e : Evidence) :
    review check_c6254c05db57_28 i e = positive check_c6254c05db57_28.mode ↔
    e.scope check_c6254c05db57_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c6254c05db57_28 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c6254c05db57_28 i e
example : tests check_c6254c05db57_28 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《呼和浩特市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009e09b32ec0
原文节选
第十五条（节选）　市接诉即办工作管理部门应当按照以下流程派单：（一）对权责明确、管辖清晰的，直接派单至市级承办单位或属地政府接诉即办工作管理部门；（二）对跨职能、跨部门和跨层级办理的事项工单双派，协同办理；（三）对权责不明确、管辖不清晰的，依照派单工作机制进行派单；（四）承办单位对职责、管辖等有异议的，依照派单异议审核机制申请退单重派。
按项核对办理要求
-/
def check_31938b23826a_15 : Rule :=
  ⟨"市接诉即办工作管理部门应当按照以下流程派单：", .duty, ["对权责明确、管辖清晰的，直接派单至市级承办单位或属地政府接诉即办工作管理部门", "对跨职能、跨部门和跨层级办理的事项工单双派，协同办理", "对权责不明确、管辖不清晰的，依照派单工作机制进行派单", "承办单位对职责、管辖等有异议的，依照派单异议审核机制申请退单重派"]⟩
theorem rule_31938b23826a_15 (i : Nat) (e : Evidence) :
    review check_31938b23826a_15 i e = positive check_31938b23826a_15.mode ↔
    e.scope check_31938b23826a_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_31938b23826a_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_31938b23826a_15 i e
example : tests check_31938b23826a_15 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《呼和浩特市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009e09b32ec0
原文节选
第二十六条（节选）　承办单位应当采取下列措施，主动发现问题、解决问题：（一）定期分析诉求办理情况，提升完善工作质效；（二）预判季节性、周期性问题，制定工作预案，做好应对处置；（三）研究新业态、新领域问题，加强服务指导和监督管理；（四）积极对接市民、企业和社会组织需求，主动回应关切；（五）用好新闻媒体资源，及时发现问题，快速响应办理。
按项核对办理要求
-/
def check_31938b23826a_26 : Rule :=
  ⟨"承办单位应当采取下列措施，主动发现问题、解决问题：", .duty, ["定期分析诉求办理情况，提升完善工作质效", "预判季节性、周期性问题，制定工作预案，做好应对处置", "研究新业态、新领域问题，加强服务指导和监督管理", "积极对接市民、企业和社会组织需求，主动回应关切", "用好新闻媒体资源，及时发现问题，快速响应办理"]⟩
theorem rule_31938b23826a_26 (i : Nat) (e : Evidence) :
    review check_31938b23826a_26 i e = positive check_31938b23826a_26.mode ↔
    e.scope check_31938b23826a_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_31938b23826a_26 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_31938b23826a_26 i e
example : tests check_31938b23826a_26 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《呼和浩特市旅游管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612883c5843c1b
原文节选
第三十二条（节选）　旅游者在旅游活动中应当履行下列义务：(一)遵守法律、法规和社会公德，尊重旅游经营者的合法经营权利和旅游从业人员的人格尊严;(二)保护旅游资源、生态环境和文物古迹，爱护旅游设施;(三)尊重旅游地的民族风俗习惯和宗教信仰;(四)维护旅游秩序，遵守旅游安全和卫生规定;(五)履行旅游合同，不向旅游从业人员提出违反其职业道德的要求;(六)法律、法规规定的其他义务。
按项核对办理要求
-/
def check_664afed4335e_32 : Rule :=
  ⟨"旅游者在旅游活动中应当履行下列义务：", .duty, ["遵守法律、法规和社会公德，尊重旅游经营者的合法经营权利和旅游从业人员的人格尊严", "保护旅游资源、生态环境和文物古迹，爱护旅游设施", "尊重旅游地的民族风俗习惯和宗教信仰", "维护旅游秩序，遵守旅游安全和卫生规定", "履行旅游合同，不向旅游从业人员提出违反其职业道德的要求", "法律、法规规定的其他义务"]⟩
theorem rule_664afed4335e_32 (i : Nat) (e : Evidence) :
    review check_664afed4335e_32 i e = positive check_664afed4335e_32.mode ↔
    e.scope check_664afed4335e_32.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_664afed4335e_32 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_664afed4335e_32 i e
example : tests check_664afed4335e_32 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《呼和浩特市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019192be11770f17
原文节选
第十八条（节选）　新建、改建、扩建建设项目按照下列要求配套建设海绵城市设施：（一）建筑与小区建设，应当因地制宜采取下沉式绿地、雨水花园、渗井等措施，提高对雨水的滞蓄、渗透和净化能力；（二）道路、广场、停车场建设，路面应当高于绿化带，使雨水径流能够自然流向绿化带，增强绿地对雨水的吸纳；（三）公园和绿地建设，除消纳自身雨水外，应当统筹考虑周边雨水径流的消纳，降低区域积水风险；（四）工业厂区应当因地制宜建设雨水收集、净化、蓄存和利用设施；（五）其他建设海绵城市设施的要求。
按项核对办理规定
-/
def check_ca3361116b48_18 : Rule :=
  ⟨"新建、改建、扩建建设项目按照下列要求配套建设海绵城市设施：", .standard, ["建筑与小区建设，应当因地制宜采取下沉式绿地、雨水花园、渗井等措施，提高对雨水的滞蓄、渗透和净化能力", "道路、广场、停车场建设，路面应当高于绿化带，使雨水径流能够自然流向绿化带，增强绿地对雨水的吸纳", "公园和绿地建设，除消纳自身雨水外，应当统筹考虑周边雨水径流的消纳，降低区域积水风险", "工业厂区应当因地制宜建设雨水收集、净化、蓄存和利用设施", "其他建设海绵城市设施的要求"]⟩
theorem rule_ca3361116b48_18 (i : Nat) (e : Evidence) :
    review check_ca3361116b48_18 i e = positive check_ca3361116b48_18.mode ↔
    e.scope check_ca3361116b48_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ca3361116b48_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ca3361116b48_18 i e
example : tests check_ca3361116b48_18 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《呼和浩特市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019192be11770f17
原文节选
第十九条（节选）　海绵城市设施的运营维护单位按照下列规定确定：（一）道路、园林绿化、排水设施等市政设施中的海绵城市设施，由相关行政主管部门或者其委托单位负责运营维护；（二）公共建筑、商业楼宇、住宅小区、工业厂区的海绵城市设施，由所有权人或者其委托单位负责运营维护；（三）政府和社会资本合作实施项目中的海绵城市设施，按照合同约定进行运营维护；（四）运营维护单位不明确的，由设施的使用人负责运营维护。
按项核对办理规定
-/
def check_ca3361116b48_19 : Rule :=
  ⟨"海绵城市设施的运营维护单位按照下列规定确定：", .standard, ["道路、园林绿化、排水设施等市政设施中的海绵城市设施，由相关行政主管部门或者其委托单位负责运营维护", "公共建筑、商业楼宇、住宅小区、工业厂区的海绵城市设施，由所有权人或者其委托单位负责运营维护", "政府和社会资本合作实施项目中的海绵城市设施，按照合同约定进行运营维护", "运营维护单位不明确的，由设施的使用人负责运营维护"]⟩
theorem rule_ca3361116b48_19 (i : Nat) (e : Evidence) :
    review check_ca3361116b48_19 i e = positive check_ca3361116b48_19.mode ↔
    e.scope check_ca3361116b48_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ca3361116b48_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ca3361116b48_19 i e
example : tests check_ca3361116b48_19 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
