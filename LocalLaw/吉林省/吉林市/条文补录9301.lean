import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《吉林市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a04603d7b5bd9
原文节选
第十七条（节选）　建设单位通过招投标方式选聘前期物业服务人的，应当在发布招标公告或者发出投标邀请书的十日前，持下列材料到物业所在地的县（市、区）人民政府物业主管部门办理招标备案：（一）与物业管理有关的物业项目开发建设的政府批件；（二）招标公告或者招标邀请书；（三）招标文件；（四）法律、法规规定的其他材料。
按项核对办理要求
-/
def check_8b1d0031dabf_17 : Rule :=
  ⟨"建设单位通过招投标方式选聘前期物业服务人的，应当在发布招标公告或者发出投标邀请书的十日前，持下列材料到物业所在地的县（市、区）人民政府物业主管部门办理招标备案：", .duty, ["与物业管理有关的物业项目开发建设的政府批件", "招标公告或者招标邀请书", "招标文件", "法律、法规规定的其他材料"]⟩
theorem rule_8b1d0031dabf_17 (i : Nat) (e : Evidence) :
    review check_8b1d0031dabf_17 i e = positive check_8b1d0031dabf_17.mode ↔
    e.scope check_8b1d0031dabf_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8b1d0031dabf_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_8b1d0031dabf_17 i e
example : tests check_8b1d0031dabf_17 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《吉林市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e07a2201e5
原文节选
第五十二条（节选）　征收营业执照记载为经营场所的非住宅房屋，被征收人依法纳税且因征收房屋造成停产停业损失的，房屋征收部门应当按照下列规定向被征收人支付停产停业损失补偿：（一）停产停业损失补偿费=（应纳税月平均所得额-月平均纳税额）×过渡期限（月）；（二）被征收人不能提供应纳税所得额或者纳税额相关证明材料的，应当委托相关专业评估机构评估确定，或者按照停产停业损失补偿费=被征收房屋价值×千分之八×过渡期限（月）确定；（三）因房屋征收部门的责任延长过渡期限的，自逾期之月起，按月计发违约金，标准为被征收房屋价值的千分之三；（四）实行货币补偿、房屋征收部门提供周转用房、产权调换房屋为现房的，按停产停业三个月支付一次性损失补偿费。
按项核对办理要求
-/
def check_8504fb5c92d5_52 : Rule :=
  ⟨"征收营业执照记载为经营场所的非住宅房屋，被征收人依法纳税且因征收房屋造成停产停业损失的，房屋征收部门应当按照下列规定向被征收人支付停产停业损失补偿：", .duty, ["停产停业损失补偿费=（应纳税月平均所得额-月平均纳税额）×过渡期限（月）", "被征收人不能提供应纳税所得额或者纳税额相关证明材料的，应当委托相关专业评估机构评估确定，或者按照停产停业损失补偿费=被征收房屋价值×千分之八×过渡期限（月）确定", "因房屋征收部门的责任延长过渡期限的，自逾期之月起，按月计发违约金，标准为被征收房屋价值的千分之三", "实行货币补偿、房屋征收部门提供周转用房、产权调换房屋为现房的，按停产停业三个月支付一次性损失补偿费"]⟩
theorem rule_8504fb5c92d5_52 (i : Nat) (e : Evidence) :
    review check_8504fb5c92d5_52 i e = positive check_8504fb5c92d5_52.mode ↔
    e.scope check_8504fb5c92d5_52.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8504fb5c92d5_52 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_8504fb5c92d5_52 i e
example : tests check_8504fb5c92d5_52 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《吉林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e6608f4fa5
原文节选
第四条（节选）　本市地方性法规可以就下列事项作出规定：（一）为执行法律、行政法规和省地方性法规的规定，需要根据本市实际作具体规定的事项；（二）属于本市地方性事务需要制定地方性法规的事项。
按项核对可选方式
-/
def check_e18200e5f990_4 : Rule :=
  ⟨"本市地方性法规可以就下列事项作出规定：", .option, ["为执行法律、行政法规和省地方性法规的规定，需要根据本市实际作具体规定的事项", "属于本市地方性事务需要制定地方性法规的事项"]⟩
theorem rule_e18200e5f990_4 (i : Nat) (e : Evidence) :
    review check_e18200e5f990_4 i e = positive check_e18200e5f990_4.mode ↔
    e.scope check_e18200e5f990_4.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e18200e5f990_4 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e18200e5f990_4 i e
example : tests check_e18200e5f990_4 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《吉林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e6608f4fa5
原文节选
第十二条（节选）　下列事项，应当由市人民代表大会制定地方性法规：（一）本市行政区域内特别重大的事项。（二）规范市人民代表大会职责的事项。（三）规范市人民代表大会常务委员会议事规则、立法程序的事项。（四）其他应当由市人民代表大会规定的事项。
按项核对地方立法事项
-/
def check_e18200e5f990_12 : Rule :=
  ⟨"下列事项，应当由市人民代表大会制定地方性法规：", .legislation, ["本市行政区域内特别重大的事项", "规范市人民代表大会职责的事项", "规范市人民代表大会常务委员会议事规则、立法程序的事项", "其他应当由市人民代表大会规定的事项"]⟩
theorem rule_e18200e5f990_12 (i : Nat) (e : Evidence) :
    review check_e18200e5f990_12 i e = positive check_e18200e5f990_12.mode ↔
    e.scope check_e18200e5f990_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e18200e5f990_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e18200e5f990_12 i e
example : tests check_e18200e5f990_12 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《吉林市城镇国有土地有偿使用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e4e3710234
原文节选
第十四条（节选）　拍卖出让须按下列规定办理：（一）由自然资源主管部门发布拍卖公告，公布出让地块的位置、面积、现状、使用年限、用途、用地规划要求和拍卖的时间、地点以及报名时间、地点；（二）参加竞买者，在规定的时间内持有效证件报名，索取“竞买须知”、“土地使用规则”等文件资料；（三）自然资源主管部门按照拍卖文件要求对竞买者资格进行审查，符合条件的发给竞买资格证书和应价牌；（四）由自然资源主管部门主持拍卖，并与土地使用权获得者当场签订出让合同并经公证，由土地使用者向自然资源主管部门支付土地使用权出让金总额百分之二十的定金；（五）土地使用权获得者缴纳土地使用权出让金等土地有偿使用费用和其他费用后，依法办理土地登记，领取国有土地使用证。
按项核对办理规定
-/
def check_a7efacf4f037_14 : Rule :=
  ⟨"拍卖出让须按下列规定办理：", .standard, ["由自然资源主管部门发布拍卖公告，公布出让地块的位置、面积、现状、使用年限、用途、用地规划要求和拍卖的时间、地点以及报名时间、地点", "参加竞买者，在规定的时间内持有效证件报名，索取“竞买须知”、“土地使用规则”等文件资料", "自然资源主管部门按照拍卖文件要求对竞买者资格进行审查，符合条件的发给竞买资格证书和应价牌", "由自然资源主管部门主持拍卖，并与土地使用权获得者当场签订出让合同并经公证，由土地使用者向自然资源主管部门支付土地使用权出让金总额百分之二十的定金", "土地使用权获得者缴纳土地使用权出让金等土地有偿使用费用和其他费用后，依法办理土地登记，领取国有土地使用证"]⟩
theorem rule_a7efacf4f037_14 (i : Nat) (e : Evidence) :
    review check_a7efacf4f037_14 i e = positive check_a7efacf4f037_14.mode ↔
    e.scope check_a7efacf4f037_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a7efacf4f037_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a7efacf4f037_14 i e
example : tests check_a7efacf4f037_14 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《吉林市文明祭祀管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018616603f426460
原文节选
第七条（节选）　本市禁止下列有碍生态环境和资源保护、妨害他人和公共秩序、宣扬封建迷信的祭祀及其他相关行为：（一）制造、销售、运输、焚烧封建迷信祭祀用品；（二）搭设灵棚或者在城市道路、广场、公共绿地、居民小区等殡葬服务单位以外的公共场所摆放花圈、花篮、挽联（幛）等祭祀用品；（三）抛撒纸钱、压桥头纸；（四）法律法规规定的其他不文明祭祀行为。
按项核对明列禁止
-/
def check_2c90b9e5672d_7 : Rule :=
  ⟨"本市禁止下列有碍生态环境和资源保护、妨害他人和公共秩序、宣扬封建迷信的祭祀及其他相关行为：", .ban, ["制造、销售、运输、焚烧封建迷信祭祀用品", "搭设灵棚或者在城市道路、广场、公共绿地、居民小区等殡葬服务单位以外的公共场所摆放花圈、花篮、挽联（幛）等祭祀用品", "抛撒纸钱、压桥头纸", "法律法规规定的其他不文明祭祀行为"]⟩
theorem rule_2c90b9e5672d_7 (i : Nat) (e : Evidence) :
    review check_2c90b9e5672d_7 i e = positive check_2c90b9e5672d_7.mode ↔
    e.scope check_2c90b9e5672d_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2c90b9e5672d_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2c90b9e5672d_7 i e
example : tests check_2c90b9e5672d_7 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《吉林市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666df9ccb01c2
原文节选
第二十一条（节选）　国家机关、企业事业单位发生撤销、终止、合并、分立变动的，其档案按照下列规定处置：（一）撤销、终止的，其全部档案向综合档案馆移交；（二）合并、分立的，其全部档案可以向综合档案馆移交，或者征得档案行政主管部门同意，由合并后的单位或者由分立后承担原单位主要职能的单位单列全宗号单独保管。
按项核对办理规定
-/
def check_b19f1ba95a1e_21 : Rule :=
  ⟨"国家机关、企业事业单位发生撤销、终止、合并、分立变动的，其档案按照下列规定处置：", .standard, ["撤销、终止的，其全部档案向综合档案馆移交", "合并、分立的，其全部档案可以向综合档案馆移交，或者征得档案行政主管部门同意，由合并后的单位或者由分立后承担原单位主要职能的单位单列全宗号单独保管"]⟩
theorem rule_b19f1ba95a1e_21 (i : Nat) (e : Evidence) :
    review check_b19f1ba95a1e_21 i e = positive check_b19f1ba95a1e_21.mode ↔
    e.scope check_b19f1ba95a1e_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b19f1ba95a1e_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b19f1ba95a1e_21 i e
example : tests check_b19f1ba95a1e_21 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《吉林市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666de455301a1
原文节选
第二十二条（节选）　禁止任何单位和个人在下列地方开荒、挖砂、采石、取土：（一）易造成水土流失的坡地；（二）沟壑边坡、沟头上部、江河两岸容易造成水土流失地带以及湖泊和水库周边地带；（三）易发生山崩、滑坡、塌方地段；（四）其他易造成水土流失危害的地区。
按项核对明列禁止
-/
def check_68580fe61262_22 : Rule :=
  ⟨"禁止任何单位和个人在下列地方开荒、挖砂、采石、取土：", .ban, ["易造成水土流失的坡地", "沟壑边坡、沟头上部、江河两岸容易造成水土流失地带以及湖泊和水库周边地带", "易发生山崩、滑坡、塌方地段", "其他易造成水土流失危害的地区"]⟩
theorem rule_68580fe61262_22 (i : Nat) (e : Evidence) :
    review check_68580fe61262_22 i e = positive check_68580fe61262_22.mode ↔
    e.scope check_68580fe61262_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_68580fe61262_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_68580fe61262_22 i e
example : tests check_68580fe61262_22 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
原文节选
第七条（节选）　应当明确专门机构，配备专职人员，负责下列物业管理工作：（一）组织业主召开首次业主大会会议，指导业主委员会换届工作；（二）监督、指导、检查物业服务企业、业主大会、业主委员会、社区居民委员会（村民委员会）的物业管理工作；（三）对违反物业管理法律、法规的行为向有关部门报告；（四）调解物业管理活动纠纷。
按项核对办理要求
-/
def check_eb7a7c354e0f_7 : Rule :=
  ⟨"应当明确专门机构，配备专职人员，负责下列物业管理工作：", .duty, ["组织业主召开首次业主大会会议，指导业主委员会换届工作", "监督、指导、检查物业服务企业、业主大会、业主委员会、社区居民委员会（村民委员会）的物业管理工作", "对违反物业管理法律、法规的行为向有关部门报告", "调解物业管理活动纠纷"]⟩
theorem rule_eb7a7c354e0f_7 (i : Nat) (e : Evidence) :
    review check_eb7a7c354e0f_7 i e = positive check_eb7a7c354e0f_7.mode ↔
    e.scope check_eb7a7c354e0f_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_eb7a7c354e0f_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_eb7a7c354e0f_7 i e
example : tests check_eb7a7c354e0f_7 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
原文节选
第三十五条（节选）　开发建设单位应当按照下列要求建设物业服务用房：（一）上下水、供电、供暖、卫生等设施齐备，具备正常使用功能；（二）物业管理区域内配置通讯、有线电视、宽带等设施的，应当在物业服务用房内预留端口，具备正常使用功能。
按项核对办理要求
-/
def check_eb7a7c354e0f_35 : Rule :=
  ⟨"开发建设单位应当按照下列要求建设物业服务用房：", .duty, ["上下水、供电、供暖、卫生等设施齐备，具备正常使用功能", "物业管理区域内配置通讯、有线电视、宽带等设施的，应当在物业服务用房内预留端口，具备正常使用功能"]⟩
theorem rule_eb7a7c354e0f_35 (i : Nat) (e : Evidence) :
    review check_eb7a7c354e0f_35 i e = positive check_eb7a7c354e0f_35.mode ↔
    e.scope check_eb7a7c354e0f_35.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_eb7a7c354e0f_35 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_eb7a7c354e0f_35 i e
example : tests check_eb7a7c354e0f_35 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
