import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《中国（安徽）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074231b560a87
原文节选
第四十九条（节选）　自贸试验区应当积极参与、支持和推动合肥都市圈、合芜蚌国家自主创新示范区、皖江城市带承接产业转移示范区和皖北承接产业转移集聚区等区域联动发展，
办理程度核对
-/
def check_9698b9dfea35_49 : Rule := ⟨"自贸试验区", .quality, "积极", "参与、支持和推动合肥都市圈、合芜蚌国家自主创新示范区、皖江城市带承接产业转移示范区和皖北承接产业转移集聚区等区域联动发展"⟩
theorem rule_9698b9dfea35_49 (e : Evidence) :
    review check_9698b9dfea35_49 e = .met ↔ fulfilled check_9698b9dfea35_49 e :=
  met_iff check_9698b9dfea35_49 e
example : tests check_9698b9dfea35_49 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de6ba41d31
原文节选
第十条（节选）　被授予专利权的单位应当依法给予职务发明创造的发明人、设计人奖励和报酬；
行动合法性核对
-/
def check_f5980266d9bc_10 : Rule := ⟨"被授予专利权的单位", .lawful, "依法", "给予职务发明创造的发明人、设计人奖励和报酬"⟩
theorem rule_f5980266d9bc_10 (e : Evidence) :
    review check_f5980266d9bc_10 e = .met ↔ fulfilled check_f5980266d9bc_10 e :=
  met_iff check_f5980266d9bc_10 e
example : tests check_f5980266d9bc_10 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de6ba41d31
原文节选
第二十二条（节选）　拥有专利权的国有资产占有单位发生主体变更、终止，以及专利权转让、质押、作价入股等情况，应当依法进行专利资产评估。
行动合法性核对
-/
def check_f5980266d9bc_22 : Rule := ⟨"拥有专利权的国有资产占有单位发生主体变更、终止，以及专利权转让、质押、作价入股等情况，", .lawful, "依法", "进行专利资产评估"⟩
theorem rule_f5980266d9bc_22 (e : Evidence) :
    review check_f5980266d9bc_22 e = .met ↔ fulfilled check_f5980266d9bc_22 e :=
  met_iff check_f5980266d9bc_22 e
example : tests check_f5980266d9bc_22 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第八十条（节选）　省人民代表大会专门委员会、常务委员会工作委员会应当提前参与有关方面的法规草案起草工作，
行动时效性核对
-/
def check_f6f074ff7291_80 : Rule := ⟨"省人民代表大会专门委员会、常务委员会工作委员会", .timing, "提前", "参与有关方面的法规草案起草工作"⟩
theorem rule_f6f074ff7291_80 (e : Evidence) :
    review check_f6f074ff7291_80 e = .met ↔ fulfilled check_f6f074ff7291_80 e :=
  met_iff check_f6f074ff7291_80 e
example : tests check_f6f074ff7291_80 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省人民代表大会常务委员会立法征求意见工作规定》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c308c5451c0
原文节选
第五条（节选）　列入省人大常委会会议议程的法规案，省人大专门委员会、常委会工作机构应当充分听取省人大代表、省人大常委会基层立法联系点、省直有关单位和设区的市及有关县（市、区）人大常委会等的意见。
办理程度核对
-/
def check_b4219dd11694_5 : Rule := ⟨"列入省人大常委会会议议程的法规案，省人大专门委员会、常委会工作机构", .quality, "充分", "听取省人大代表、省人大常委会基层立法联系点、省直有关单位和设区的市及有关县（市、区）人大常委会等的意见"⟩
theorem rule_b4219dd11694_5 (e : Evidence) :
    review check_b4219dd11694_5 e = .met ↔ fulfilled check_b4219dd11694_5 e :=
  met_iff check_b4219dd11694_5 e
example : tests check_b4219dd11694_5 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975214eb6b3a11
原文节选
第五条（节选）　常务委员会举行会议，应当合理安排会期、议程和日程，
办理程度核对
-/
def check_2ae63ddb6c9a_5 : Rule := ⟨"常务委员会举行会议，", .quality, "合理", "安排会期、议程和日程"⟩
theorem rule_2ae63ddb6c9a_5 (e : Evidence) :
    review check_2ae63ddb6c9a_5 e = .met ↔ fulfilled check_2ae63ddb6c9a_5 e :=
  met_iff check_2ae63ddb6c9a_5 e
example : tests check_2ae63ddb6c9a_5 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省价格条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941afdb9f67646
原文节选
第十八条（节选）　制定、调整与城乡居民生活关系密切的政府指导价、政府定价，应当充分考虑低收入群体的利益。
办理程度核对
-/
def check_a3d6ad48f021_18 : Rule := ⟨"制定、调整与城乡居民生活关系密切的政府指导价、政府定价，", .quality, "充分", "考虑低收入群体的利益"⟩
theorem rule_a3d6ad48f021_18 (e : Evidence) :
    review check_a3d6ad48f021_18 e = .met ↔ fulfilled check_a3d6ad48f021_18 e :=
  met_iff check_a3d6ad48f021_18 e
example : tests check_a3d6ad48f021_18 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省企业和企业经营管理者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd58140d75
原文节选
第五条（节选）　企业联合会、企业家联合会、商会、各类行业协会，应当依法维护企业和企业经营管理者的合法权益，
行动合法性核对
-/
def check_7a3bfb0c86f2_5 : Rule := ⟨"企业联合会、企业家联合会、商会、各类行业协会，", .lawful, "依法", "维护企业和企业经营管理者的合法权益"⟩
theorem rule_7a3bfb0c86f2_5 (e : Evidence) :
    review check_7a3bfb0c86f2_5 e = .met ↔ fulfilled check_7a3bfb0c86f2_5 e :=
  met_iff check_7a3bfb0c86f2_5 e
example : tests check_7a3bfb0c86f2_5 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941afee0d77653
原文节选
第五十三条（节选）　省、设区的市人民政府有关部门应当依法制定涉企轻微违法行为不予行政处罚清单，
行动合法性核对
-/
def check_7582db11e014_53 : Rule := ⟨"省、设区的市人民政府有关部门", .lawful, "依法", "制定涉企轻微违法行为不予行政处罚清单"⟩
theorem rule_7582db11e014_53 (e : Evidence) :
    review check_7582db11e014_53 e = .met ↔ fulfilled check_7582db11e014_53 e :=
  met_iff check_7582db11e014_53 e
example : tests check_7582db11e014_53 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省促进大别山等革命老区振兴发展条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814c2b70b45740
原文节选
第六条（节选）　革命老区应当充分利用振兴发展扶持政策，
办理程度核对
-/
def check_29a923e2d56e_6 : Rule := ⟨"革命老区", .quality, "充分", "利用振兴发展扶持政策"⟩
theorem rule_29a923e2d56e_6 (e : Evidence) :
    review check_29a923e2d56e_6 e = .met ↔ fulfilled check_29a923e2d56e_6 e :=
  met_iff check_29a923e2d56e_6 e
example : tests check_29a923e2d56e_6 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166f0bc7ab7124d
原文节选
第二十三条（节选）　科技中介服务机构应当依法提供服务，
行动合法性核对
-/
def check_b856d81d772a_23 : Rule := ⟨"科技中介服务机构", .lawful, "依法", "提供服务"⟩
theorem rule_b856d81d772a_23 (e : Evidence) :
    review check_b856d81d772a_23 e = .met ↔ fulfilled check_b856d81d772a_23 e :=
  met_iff check_b856d81d772a_23 e
example : tests check_b856d81d772a_23 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165121c2f380032
原文节选
第三十七条（节选）　当事人应当按照规定支付公证费。
行动与明示依据核对
-/
def check_76c26e2caae5_37 : Rule := ⟨"当事人", .reference, "按照规定", "支付公证费"⟩
theorem rule_76c26e2caae5_37 (e : Evidence) :
    review check_76c26e2caae5_37 e = .met ↔ fulfilled check_76c26e2caae5_37 e :=
  met_iff check_76c26e2caae5_37 e
example : tests check_76c26e2caae5_37 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省关于律师执业的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d99cf0c53
原文节选
第八条（节选）　律师应当依法履行法律援助义务，
行动合法性核对
-/
def check_24e6fb19d3e7_8 : Rule := ⟨"律师", .lawful, "依法", "履行法律援助义务"⟩
theorem rule_24e6fb19d3e7_8 (e : Evidence) :
    review check_24e6fb19d3e7_8 e = .met ↔ fulfilled check_24e6fb19d3e7_8 e :=
  met_iff check_24e6fb19d3e7_8 e
example : tests check_24e6fb19d3e7_8 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省关于律师执业的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d99cf0c53
原文节选
第十八条（节选）　人民法院确定案件开庭日期，应当依法给予律师出庭必要的准备时间。
行动合法性核对
-/
def check_24e6fb19d3e7_18 : Rule := ⟨"人民法院确定案件开庭日期，", .lawful, "依法", "给予律师出庭必要的准备时间"⟩
theorem rule_24e6fb19d3e7_18 (e : Evidence) :
    review check_24e6fb19d3e7_18 e = .met ↔ fulfilled check_24e6fb19d3e7_18 e :=
  met_iff check_24e6fb19d3e7_18 e
example : tests check_24e6fb19d3e7_18 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843da824212ea5
原文节选
第七条（节选）　老年人子女及其他负有赡养、扶养义务的人员，应当依法履行对老年人的经济供养、生活照料、医疗护理、精神慰藉等义务。
行动合法性核对
-/
def check_11ce53b2c413_7 : Rule := ⟨"老年人子女及其他负有赡养、扶养义务的人员，", .lawful, "依法", "履行对老年人的经济供养、生活照料、医疗护理、精神慰藉等义务"⟩
theorem rule_11ce53b2c413_7 (e : Evidence) :
    review check_11ce53b2c413_7 e = .met ↔ fulfilled check_11ce53b2c413_7 e :=
  met_iff check_11ce53b2c413_7 e
example : tests check_11ce53b2c413_7 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843da824212ea5
原文节选
第四十九条（节选）　县级以上人民政府应当按照规定制定基本养老服务清单，
行动与明示依据核对
-/
def check_11ce53b2c413_49 : Rule := ⟨"县级以上人民政府", .reference, "按照规定", "制定基本养老服务清单"⟩
theorem rule_11ce53b2c413_49 (e : Evidence) :
    review check_11ce53b2c413_49 e = .met ↔ fulfilled check_11ce53b2c413_49 e :=
  met_iff check_11ce53b2c413_49 e
example : tests check_11ce53b2c413_49 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd80dda2d51c5
原文节选
第八条（节选）　工会应当依法开展劳动法律监督，
行动合法性核对
-/
def check_5546a2343297_8 : Rule := ⟨"工会", .lawful, "依法", "开展劳动法律监督"⟩
theorem rule_5546a2343297_8 (e : Evidence) :
    review check_5546a2343297_8 e = .met ↔ fulfilled check_5546a2343297_8 e :=
  met_iff check_5546a2343297_8 e
example : tests check_5546a2343297_8 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221ae363fa
原文节选
第四条（节选）　省、设区的市人民政府应当科学制定司法鉴定行业发展规划，
办理程度核对
-/
def check_f750bbe7913a_4 : Rule := ⟨"省、设区的市人民政府", .quality, "科学", "制定司法鉴定行业发展规划"⟩
theorem rule_f750bbe7913a_4 (e : Evidence) :
    review check_f750bbe7913a_4 e = .met ↔ fulfilled check_f750bbe7913a_4 e :=
  met_iff check_f750bbe7913a_4 e
example : tests check_f750bbe7913a_4 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省各级人民代表大会常务委员会执法检查工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0dcaaec25ee
原文节选
第十九条（节选）　执法检查工作应当充分运用互联网、大数据等现代信息技术开展调查研究，
办理程度核对
-/
def check_f14b4dd1680f_19 : Rule := ⟨"执法检查工作", .quality, "充分", "运用互联网、大数据等现代信息技术开展调查研究"⟩
theorem rule_f14b4dd1680f_19 (e : Evidence) :
    review check_f14b4dd1680f_19 e = .met ↔ fulfilled check_f14b4dd1680f_19 e :=
  met_iff check_f14b4dd1680f_19 e
example : tests check_f14b4dd1680f_19 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省商会条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdad744254e60
原文节选
第八条（节选）　商会应当主动加强与长三角地区商会的对接，
办理程度核对
-/
def check_9a2f85d84462_8 : Rule := ⟨"商会", .quality, "主动", "加强与长三角地区商会的对接"⟩
theorem rule_9a2f85d84462_8 (e : Evidence) :
    review check_9a2f85d84462_8 e = .met ↔ fulfilled check_9a2f85d84462_8 e :=
  met_iff check_9a2f85d84462_8 e
example : tests check_9a2f85d84462_8 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9b6980a91
原文节选
第十七条（节选）　村庄规划应当合理配置规划区内各类生产要素，
办理程度核对
-/
def check_c6e0413dde15_17 : Rule := ⟨"村庄规划", .quality, "合理", "配置规划区内各类生产要素"⟩
theorem rule_c6e0413dde15_17 (e : Evidence) :
    review check_c6e0413dde15_17 e = .met ↔ fulfilled check_c6e0413dde15_17 e :=
  met_iff check_c6e0413dde15_17 e
example : tests check_c6e0413dde15_17 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9b6980a91
原文节选
第二十五条（节选）　城市的建设和发展，应当优先安排基础设施、公共服务设施和中低收入居民住房的建设，
行动优先性核对
-/
def check_c6e0413dde15_25 : Rule := ⟨"城市的建设和发展，", .priority, "优先", "安排基础设施、公共服务设施和中低收入居民住房的建设"⟩
theorem rule_c6e0413dde15_25 (e : Evidence) :
    review check_c6e0413dde15_25 e = .met ↔ fulfilled check_c6e0413dde15_25 e :=
  met_iff check_c6e0413dde15_25 e
example : tests check_c6e0413dde15_25 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省城镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbe37b0c2e
原文节选
第十五条（节选）　新建居民住宅应当按照一户一表、水表出户、计量到户的要求进行设计和建设。
行动与明示依据核对
-/
def check_d8df6690cc69_15 : Rule := ⟨"新建居民住宅", .reference, "按照一户一表、水表出户、计量到户的要求", "进行设计和建设"⟩
theorem rule_d8df6690cc69_15 (e : Evidence) :
    review check_d8df6690cc69_15 e = .met ↔ fulfilled check_d8df6690cc69_15 e :=
  met_iff check_d8df6690cc69_15 e
example : tests check_d8df6690cc69_15 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66aad02d0612
原文节选
第十二条（节选）　燃气设施工程建设应当严格执行有关法律、法规规定，
办理程度核对
-/
def check_5a97323663a8_12 : Rule := ⟨"燃气设施工程建设", .quality, "严格", "执行有关法律、法规规定"⟩
theorem rule_5a97323663a8_12 (e : Evidence) :
    review check_5a97323663a8_12 e = .met ↔ fulfilled check_5a97323663a8_12 e :=
  met_iff check_5a97323663a8_12 e
example : tests check_5a97323663a8_12 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f5128ea21a7
原文节选
第六条（节选）　国家机关、群团组织、企事业单位、新闻媒体等应当按照各自职责开展法治宣传教育，
行动与明示依据核对
-/
def check_45e59abc919f_6 : Rule := ⟨"国家机关、群团组织、企事业单位、新闻媒体等", .reference, "按照各自职责", "开展法治宣传教育"⟩
theorem rule_45e59abc919f_6 (e : Evidence) :
    review check_45e59abc919f_6 e = .met ↔ fulfilled check_45e59abc919f_6 e :=
  met_iff check_45e59abc919f_6 e
example : tests check_45e59abc919f_6 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179ca51dfbe0f35
原文节选
第三条（节选）　大数据发展应当全面实施国家大数据战略，
办理程度核对
-/
def check_c9e07fee6bf6_3 : Rule := ⟨"大数据发展", .quality, "全面", "实施国家大数据战略"⟩
theorem rule_c9e07fee6bf6_3 (e : Evidence) :
    review check_c9e07fee6bf6_3 e = .met ↔ fulfilled check_c9e07fee6bf6_3 e :=
  met_iff check_c9e07fee6bf6_3 e
example : tests check_c9e07fee6bf6_3 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb30850b83
原文节选
第二十七条（节选）　家庭、社区应当充分利用各类教育资源，
办理程度核对
-/
def check_4a2203e96636_27 : Rule := ⟨"家庭、社区", .quality, "充分", "利用各类教育资源"⟩
theorem rule_4a2203e96636_27 (e : Evidence) :
    review check_4a2203e96636_27 e = .met ↔ fulfilled check_4a2203e96636_27 e :=
  met_iff check_4a2203e96636_27 e
example : tests check_4a2203e96636_27 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190818aa4d01d3a
原文节选
第四十六条（节选）　对使用燃气的餐饮等涉及多个负有安全生产监督管理职责部门的行业，县级以上人民政府应当根据监督管理职责确定一个牵头执法部门，
行动与明示依据核对
-/
def check_685a58746ce8_46 : Rule := ⟨"对使用燃气的餐饮等涉及多个负有安全生产监督管理职责部门的行业，县级以上人民政府", .reference, "根据监督管理职责", "确定一个牵头执法部门"⟩
theorem rule_685a58746ce8_46 (e : Evidence) :
    review check_685a58746ce8_46 e = .met ↔ fulfilled check_685a58746ce8_46 e :=
  met_iff check_685a58746ce8_46 e
example : tests check_685a58746ce8_46 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4bd616f5
原文节选
第四十三条（节选）　宗教团体、宗教院校、宗教活动场所对在宗教活动中形成的有保存价值的文字、图表、声像等历史记录，应当依法建立档案，
行动合法性核对
-/
def check_761811f510b9_43 : Rule := ⟨"宗教团体、宗教院校、宗教活动场所对在宗教活动中形成的有保存价值的文字、图表、声像等历史记录，", .lawful, "依法", "建立档案"⟩
theorem rule_761811f510b9_43 (e : Evidence) :
    review check_761811f510b9_43 e = .met ↔ fulfilled check_761811f510b9_43 e :=
  met_iff check_761811f510b9_43 e
example : tests check_761811f510b9_43 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国乡村振兴促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01843db34a065650
原文节选
第三十九条（节选）　编制村庄规划应当充分听取村民意见，
办理程度核对
-/
def check_2a24444358fe_39 : Rule := ⟨"编制村庄规划", .quality, "充分", "听取村民意见"⟩
theorem rule_2a24444358fe_39 (e : Evidence) :
    review check_2a24444358fe_39 e = .met ↔ fulfilled check_2a24444358fe_39 e :=
  met_iff check_2a24444358fe_39 e
example : tests check_2a24444358fe_39 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国土壤污染防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fdc30f622b
原文节选
第十三条（节选）　可能造成土壤污染的建设项目，应当依法进行环境影响评价。
行动合法性核对
-/
def check_f81f171ae96c_13 : Rule := ⟨"可能造成土壤污染的建设项目，", .lawful, "依法", "进行环境影响评价"⟩
theorem rule_f81f171ae96c_13 (e : Evidence) :
    review check_f81f171ae96c_13 e = .met ↔ fulfilled check_f81f171ae96c_13 e :=
  met_iff check_f81f171ae96c_13 e
example : tests check_f81f171ae96c_13 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172ca512f300ab2
原文节选
第二十条（节选）　不设区的市、市辖区人民政府或其上级人民政府应当逐步建立居民委员会成员的医疗保险、养老保险制度。
办理程度核对
-/
def check_207c37535c43_20 : Rule := ⟨"不设区的市、市辖区人民政府或其上级人民政府", .quality, "逐步", "建立居民委员会成员的医疗保险、养老保险制度"⟩
theorem rule_207c37535c43_20 (e : Evidence) :
    review check_207c37535c43_20 e = .met ↔ fulfilled check_207c37535c43_20 e :=
  met_iff check_207c37535c43_20 e
example : tests check_207c37535c43_20 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941af46d1c67d3
原文节选
第十八条（节选）　各级人民政府和有关部门在突发事件应对工作中，应当依法给予孕期、产期、哺乳期妇女和婴幼儿特殊、优先保护。
行动合法性核对
-/
def check_a8e4bc7c704c_18 : Rule := ⟨"各级人民政府和有关部门在突发事件应对工作中，", .lawful, "依法", "给予孕期、产期、哺乳期妇女和婴幼儿特殊、优先保护"⟩
theorem rule_a8e4bc7c704c_18 (e : Evidence) :
    review check_a8e4bc7c704c_18 e = .met ↔ fulfilled check_a8e4bc7c704c_18 e :=
  met_iff check_a8e4bc7c704c_18 e
example : tests check_a8e4bc7c704c_18 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941af46d1c67d3
原文节选
第三十一条（节选）　农村土地承包期内，妇女因结婚、离婚、丧偶等原因分户并申请变更承包合同的，发包方应当依法办理相关变更手续。
行动合法性核对
-/
def check_a8e4bc7c704c_31 : Rule := ⟨"农村土地承包期内，妇女因结婚、离婚、丧偶等原因分户并申请变更承包合同的，发包方", .lawful, "依法", "办理相关变更手续"⟩
theorem rule_a8e4bc7c704c_31 (e : Evidence) :
    review check_a8e4bc7c704c_31 e = .met ↔ fulfilled check_a8e4bc7c704c_31 e :=
  met_iff check_a8e4bc7c704c_31 e
example : tests check_a8e4bc7c704c_31 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d41657cbb
原文节选
第三十八条（节选）　工会经费的使用应当依法接受国家的监督。
行动合法性核对
-/
def check_62a0a78be093_38 : Rule := ⟨"工会经费的使用", .lawful, "依法", "接受国家的监督"⟩
theorem rule_62a0a78be093_38 (e : Evidence) :
    review check_62a0a78be093_38 e = .met ↔ fulfilled check_62a0a78be093_38 e :=
  met_iff check_62a0a78be093_38 e
example : tests check_62a0a78be093_38 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194d9fd0de1733c
原文节选
第十条（节选）　归侨、侨眷投资高新技术企业、产品出口企业、开发性农业项目，开办生产性企业，各级人民政府应当按照规定给予支持，
行动与明示依据核对
-/
def check_e5efa481b26e_10 : Rule := ⟨"归侨、侨眷投资高新技术企业、产品出口企业、开发性农业项目，开办生产性企业，各级人民政府", .reference, "按照规定", "给予支持"⟩
theorem rule_e5efa481b26e_10 (e : Evidence) :
    review check_e5efa481b26e_10 e = .met ↔ fulfilled check_e5efa481b26e_10 e :=
  met_iff check_e5efa481b26e_10 e
example : tests check_e5efa481b26e_10 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284319cb0292
原文节选
第五条（节选）　各级人民政府及有关部门、各级各类学校和其他教育机构应当严格管理教师队伍，
办理程度核对
-/
def check_1c27c6e89571_5 : Rule := ⟨"各级人民政府及有关部门、各级各类学校和其他教育机构", .quality, "严格", "管理教师队伍"⟩
theorem rule_1c27c6e89571_5 (e : Evidence) :
    review check_1c27c6e89571_5 e = .met ↔ fulfilled check_1c27c6e89571_5 e :=
  met_iff check_1c27c6e89571_5 e
example : tests check_1c27c6e89571_5 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284319cb0292
原文节选
第六条（节选）　教师应当依法履行义务、行使权利，
行动合法性核对
-/
def check_1c27c6e89571_6 : Rule := ⟨"教师", .lawful, "依法", "履行义务、行使权利"⟩
theorem rule_1c27c6e89571_6 (e : Evidence) :
    review check_1c27c6e89571_6 e = .met ↔ fulfilled check_1c27c6e89571_6 e :=
  met_iff check_1c27c6e89571_6 e
example : tests check_1c27c6e89571_6 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国电力法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c77fff0b0f0f
原文节选
第二十一条（节选）　各类电源接入电网，以及增量配电网、微电网与省级以下电网互联，应当依法规范、公开透明。
行动合法性核对
-/
def check_b06286f3bb1d_21 : Rule := ⟨"各类电源接入电网，以及增量配电网、微电网与省级以下电网互联，", .lawful, "依法", "规范、公开透明"⟩
theorem rule_b06286f3bb1d_21 (e : Evidence) :
    review check_b06286f3bb1d_21 e = .met ↔ fulfilled check_b06286f3bb1d_21 e :=
  met_iff check_b06286f3bb1d_21 e
example : tests check_b06286f3bb1d_21 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d156c7c8d
原文节选
第十四条（节选）　矿山企业必须按国家规定对粉尘浓度和作业场所空气中的有害物质浓度进行检测；
行动与明示依据核对
-/
def check_f641ea2e23fc_14 : Rule := ⟨"矿山企业", .reference, "按国家规定", "对粉尘浓度和作业场所空气中的有害物质浓度进行检测"⟩
theorem rule_f641ea2e23fc_14 (e : Evidence) :
    review check_f641ea2e23fc_14 e = .met ↔ fulfilled check_f641ea2e23fc_14 e :=
  met_iff check_f641ea2e23fc_14 e
example : tests check_f641ea2e23fc_14 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国粮食安全保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181987864eb01987e2870302c62
原文节选
第二十六条（节选）　省人民政府财政、发展改革、粮食和储备等部门应当按照国家规定健全完善粮食风险基金管理制度，
行动与明示依据核对
-/
def check_6af9ac4b316a_26 : Rule := ⟨"省人民政府财政、发展改革、粮食和储备等部门", .reference, "按照国家规定", "健全完善粮食风险基金管理制度"⟩
theorem rule_6af9ac4b316a_26 (e : Evidence) :
    review check_6af9ac4b316a_26 e = .met ↔ fulfilled check_6af9ac4b316a_26 e :=
  met_iff check_6af9ac4b316a_26 e
example : tests check_6af9ac4b316a_26 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国航道法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966164ff1a43a2
原文节选
第十条（节选）　航道规划中确定的航道建设用地应当依法纳入国土空间规划，
行动合法性核对
-/
def check_b3248b2e4633_10 : Rule := ⟨"航道规划中确定的航道建设用地", .lawful, "依法", "纳入国土空间规划"⟩
theorem rule_b3248b2e4633_10 (e : Evidence) :
    review check_b3248b2e4633_10 e = .met ↔ fulfilled check_b3248b2e4633_10 e :=
  met_iff check_b3248b2e4633_10 e
example : tests check_b3248b2e4633_10 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06c29307c2e
原文节选
第三十一条（节选）　社会审计机构监管部门应当依法加强对社会审计机构及人员的指导和管理，
行动合法性核对
-/
def check_21f3867fc71d_31 : Rule := ⟨"社会审计机构监管部门", .lawful, "依法", "加强对社会审计机构及人员的指导和管理"⟩
theorem rule_21f3867fc71d_31 (e : Evidence) :
    review check_21f3867fc71d_31 e = .met ↔ fulfilled check_21f3867fc71d_31 e :=
  met_iff check_21f3867fc71d_31 e
example : tests check_21f3867fc71d_31 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b846aca9451ce
原文节选
第十四条（节选）　新建、改建和扩建市政设施应当按照有关工程建设标准进行抗灾设防。
行动与明示依据核对
-/
def check_e721475e534e_14 : Rule := ⟨"新建、改建和扩建市政设施", .reference, "按照有关工程建设标准", "进行抗灾设防"⟩
theorem rule_e721475e534e_14 (e : Evidence) :
    review check_e721475e534e_14 e = .met ↔ fulfilled check_e721475e534e_14 e :=
  met_iff check_e721475e534e_14 e
example : tests check_e721475e534e_14 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6d67a1345
原文节选
第五条（节选）　县级以上人民政府广播电视行政部门负责本行政区域内广播电视管理工作，其他相关部门应当按照各自职责做好广播电视管理工作。
行动与明示依据核对
-/
def check_a6fb4b4326b4_5 : Rule := ⟨"县级以上人民政府广播电视行政部门负责本行政区域内广播电视管理工作，其他相关部门", .reference, "按照各自职责", "做好广播电视管理工作"⟩
theorem rule_a6fb4b4326b4_5 (e : Evidence) :
    review check_a6fb4b4326b4_5 e = .met ↔ fulfilled check_a6fb4b4326b4_5 e :=
  met_iff check_a6fb4b4326b4_5 e
example : tests check_a6fb4b4326b4_5 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773c6faf555caf
原文节选
第三十四条（节选）　审计机关应当依法加强对政府投资的工程建设项目的审计监督，
行动合法性核对
-/
def check_7e4076edc1b0_34 : Rule := ⟨"审计机关", .lawful, "依法", "加强对政府投资的工程建设项目的审计监督"⟩
theorem rule_7e4076edc1b0_34 (e : Evidence) :
    review check_7e4076edc1b0_34 e = .met ↔ fulfilled check_7e4076edc1b0_34 e :=
  met_iff check_7e4076edc1b0_34 e
example : tests check_7e4076edc1b0_34 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807463fc7b10bf
原文节选
第二十六条（节选）　使用国有资金的建设工程，应当依法接受审计监督和财政监督。
行动合法性核对
-/
def check_49976b2cb930_26 : Rule := ⟨"使用国有资金的建设工程，", .lawful, "依法", "接受审计监督和财政监督"⟩
theorem rule_49976b2cb930_26 (e : Evidence) :
    review check_49976b2cb930_26 e = .met ↔ fulfilled check_49976b2cb930_26 e :=
  met_iff check_49976b2cb930_26 e
example : tests check_49976b2cb930_26 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d01807457514a0cc7
原文节选
第三条（节选）　抗旱应当优先保障城乡居民生活用水，
行动优先性核对
-/
def check_38276d6bed22_3 : Rule := ⟨"抗旱", .priority, "优先", "保障城乡居民生活用水"⟩
theorem rule_38276d6bed22_3 (e : Evidence) :
    review check_38276d6bed22_3 e = .met ↔ fulfilled check_38276d6bed22_3 e :=
  met_iff check_38276d6bed22_3 e
example : tests check_38276d6bed22_3 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197521056be39e6
原文节选
第十九条（节选）　是村集体经济组织成员的，其成员资格及相关权益应当依法予以保留。
行动合法性核对
-/
def check_95cb8e645411_19 : Rule := ⟨"是村集体经济组织成员的，其成员资格及相关权益", .lawful, "依法", "予以保留"⟩
theorem rule_95cb8e645411_19 (e : Evidence) :
    review check_95cb8e645411_19 e = .met ↔ fulfilled check_95cb8e645411_19 e :=
  met_iff check_95cb8e645411_19 e
example : tests check_95cb8e645411_19 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197521056be39e6
原文节选
第二十六条（节选）　烈士、因公牺牲军人的遗属和符合规定条件的军人配偶，当地人民政府应当优先安排就业。
行动优先性核对
-/
def check_95cb8e645411_26 : Rule := ⟨"烈士、因公牺牲军人的遗属和符合规定条件的军人配偶，当地人民政府", .priority, "优先", "安排就业"⟩
theorem rule_95cb8e645411_26 (e : Evidence) :
    review check_95cb8e645411_26 e = .met ↔ fulfilled check_95cb8e645411_26 e :=
  met_iff check_95cb8e645411_26 e
example : tests check_95cb8e645411_26 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省新就业形态劳动者劳动权益保障规定》
https://flk.npc.gov.cn/detail?id=ff808181987864eb01987e3a49802dee
原文节选
第九条（节选）　平台企业、平台用工合作企业应当依法依规承担用工主体责任。
行动合法性核对
-/
def check_e09639a590d7_9 : Rule := ⟨"平台企业、平台用工合作企业", .lawful, "依法依规", "承担用工主体责任"⟩
theorem rule_e09639a590d7_9 (e : Evidence) :
    review check_e09639a590d7_9 e = .met ↔ fulfilled check_e09639a590d7_9 e :=
  met_iff check_e09639a590d7_9 e
example : tests check_e09639a590d7_9 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省新就业形态劳动者劳动权益保障规定》
https://flk.npc.gov.cn/detail?id=ff808181987864eb01987e3a49802dee
原文节选
第十四条（节选）　平台企业、平台用工合作企业应当科学确定新就业形态劳动者的工作量和劳动强度，
办理程度核对
-/
def check_e09639a590d7_14 : Rule := ⟨"平台企业、平台用工合作企业", .quality, "科学", "确定新就业形态劳动者的工作量和劳动强度"⟩
theorem rule_e09639a590d7_14 (e : Evidence) :
    review check_e09639a590d7_14 e = .met ↔ fulfilled check_e09639a590d7_14 e :=
  met_iff check_e09639a590d7_14 e
example : tests check_e09639a590d7_14 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a17d83e5144
原文节选
第六条（节选）　国家机关、人民团体、企业事业单位、社会组织、基层群众性自治组织、未成年人的监护人和其他成年人以及有关方面，应当依法履行未成年人保护职责。
行动合法性核对
-/
def check_c64f875be52e_6 : Rule := ⟨"国家机关、人民团体、企业事业单位、社会组织、基层群众性自治组织、未成年人的监护人和其他成年人以及有关方面，", .lawful, "依法", "履行未成年人保护职责"⟩
theorem rule_c64f875be52e_6 (e : Evidence) :
    review check_c64f875be52e_6 e = .met ↔ fulfilled check_c64f875be52e_6 e :=
  met_iff check_c64f875be52e_6 e
example : tests check_c64f875be52e_6 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a17d83e5144
原文节选
第二十四条（节选）　婴幼儿照护服务机构、早期教育服务机构、校外培训机构、校外托管机构等应当依法开展与未成年人相关的服务和培训业务，
行动合法性核对
-/
def check_c64f875be52e_24 : Rule := ⟨"婴幼儿照护服务机构、早期教育服务机构、校外培训机构、校外托管机构等", .lawful, "依法", "开展与未成年人相关的服务和培训业务"⟩
theorem rule_c64f875be52e_24 (e : Evidence) :
    review check_c64f875be52e_24 e = .met ↔ fulfilled check_c64f875be52e_24 e :=
  met_iff check_c64f875be52e_24 e
example : tests check_c64f875be52e_24 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省林长制条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa28049322642
原文节选
第十五条（节选）　有关部门对林长制办事机构转交的投诉举报应当依法处理并及时反馈。
行动合法性核对
-/
def check_9cdf638a6ef6_15 : Rule := ⟨"有关部门对林长制办事机构转交的投诉举报", .lawful, "依法", "处理并及时反馈"⟩
theorem rule_9cdf638a6ef6_15 (e : Evidence) :
    review check_9cdf638a6ef6_15 e = .met ↔ fulfilled check_9cdf638a6ef6_15 e :=
  met_iff check_9cdf638a6ef6_15 e
example : tests check_9cdf638a6ef6_15 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省民族工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1133910bc
原文节选
第九条（节选）　民族乡人民政府其他工作人员，应当合理配备建立民族乡的少数民族和其他少数民族公民。
办理程度核对
-/
def check_0c2e78fc951c_9 : Rule := ⟨"民族乡人民政府其他工作人员，", .quality, "合理", "配备建立民族乡的少数民族和其他少数民族公民"⟩
theorem rule_0c2e78fc951c_9 (e : Evidence) :
    review check_0c2e78fc951c_9 e = .met ↔ fulfilled check_0c2e78fc951c_9 e :=
  met_iff check_0c2e78fc951c_9 e
example : tests check_0c2e78fc951c_9 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省气候资源开发利用和保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecece4bba0930
原文节选
第二十一条（节选）　淮北平原、江淮丘陵等水资源短缺地区和季节性干旱地区应当充分利用云水资源，
办理程度核对
-/
def check_5c471251fbd6_21 : Rule := ⟨"淮北平原、江淮丘陵等水资源短缺地区和季节性干旱地区", .quality, "充分", "利用云水资源"⟩
theorem rule_5c471251fbd6_21 (e : Evidence) :
    review check_5c471251fbd6_21 e = .met ↔ fulfilled check_5c471251fbd6_21 e :=
  met_iff check_5c471251fbd6_21 e
example : tests check_5c471251fbd6_21 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831becf3f46010
原文节选
第四十条（节选）　医院的门诊楼和病房楼、养老院、福利院等人员密集场所，应当依法落实消防安全责任，
行动合法性核对
-/
def check_797aea3f5e44_40 : Rule := ⟨"医院的门诊楼和病房楼、养老院、福利院等人员密集场所，", .lawful, "依法", "落实消防安全责任"⟩
theorem rule_797aea3f5e44_40 (e : Evidence) :
    review check_797aea3f5e44_40 e = .met ↔ fulfilled check_797aea3f5e44_40 e :=
  met_iff check_797aea3f5e44_40 e
example : tests check_797aea3f5e44_40 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省湖泊管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074626aaa0fe9
原文节选
第二十二条（节选）　湖泊的人工养殖应当科学确定养殖密度，
办理程度核对
-/
def check_859254ef0180_22 : Rule := ⟨"湖泊的人工养殖", .quality, "科学", "确定养殖密度"⟩
theorem rule_859254ef0180_22 (e : Evidence) :
    review check_859254ef0180_22 e = .met ↔ fulfilled check_859254ef0180_22 e :=
  met_iff check_859254ef0180_22 e
example : tests check_859254ef0180_22 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省湖泊管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074626aaa0fe9
原文节选
第三十二条（节选）　依法获得批准的建设项目，应当按照批准的方案进行施工，
行动与明示依据核对
-/
def check_859254ef0180_32 : Rule := ⟨"依法获得批准的建设项目，", .reference, "按照批准的方案", "进行施工"⟩
theorem rule_859254ef0180_32 (e : Evidence) :
    review check_859254ef0180_32 e = .met ↔ fulfilled check_859254ef0180_32 e :=
  met_iff check_859254ef0180_32 e
example : tests check_859254ef0180_32 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773d6de72d46f3
原文节选
第三条（节选）　单位和个人应当积极参加爱国卫生活动。
办理程度核对
-/
def check_e5f7a5454c9e_3 : Rule := ⟨"单位和个人", .quality, "积极", "参加爱国卫生活动"⟩
theorem rule_e5f7a5454c9e_3 (e : Evidence) :
    review check_e5f7a5454c9e_3 e = .met ↔ fulfilled check_e5f7a5454c9e_3 e :=
  met_iff check_e5f7a5454c9e_3 e
example : tests check_e5f7a5454c9e_3 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省畜产品质量安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760759728f3655
原文节选
第七条（节选）　养殖专业户应当逐步实行标准化饲养。
办理程度核对
-/
def check_5bf7acbd44e9_7 : Rule := ⟨"养殖专业户", .quality, "逐步", "实行标准化饲养"⟩
theorem rule_5bf7acbd44e9_7 (e : Evidence) :
    review check_5bf7acbd44e9_7 e = .met ↔ fulfilled check_5bf7acbd44e9_7 e :=
  met_iff check_5bf7acbd44e9_7 e
example : tests check_5bf7acbd44e9_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省矿产资源管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841bba4013c
原文节选
第四条（节选）　开采矿产资源必须依法缴纳矿产资源税和资源补偿费。
行动合法性核对
-/
def check_a5e857bb1b65_4 : Rule := ⟨"开采矿产资源", .lawful, "依法", "缴纳矿产资源税和资源补偿费"⟩
theorem rule_a5e857bb1b65_4 (e : Evidence) :
    review check_a5e857bb1b65_4 e = .met ↔ fulfilled check_a5e857bb1b65_4 e :=
  met_iff check_a5e857bb1b65_4 e
example : tests check_a5e857bb1b65_4 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省粮食作物生长期保护规定》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831bda3db96d02
原文节选
第五条（节选）　村（居）民委员会、农村集体经济组织应当依法承担粮食作物生长期保护的相关责任，
行动合法性核对
-/
def check_93a8f2147b5d_5 : Rule := ⟨"村（居）民委员会、农村集体经济组织", .lawful, "依法", "承担粮食作物生长期保护的相关责任"⟩
theorem rule_93a8f2147b5d_5 (e : Evidence) :
    review check_93a8f2147b5d_5 e = .met ↔ fulfilled check_93a8f2147b5d_5 e :=
  met_iff check_93a8f2147b5d_5 e
example : tests check_93a8f2147b5d_5 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180746099a80f3e
原文节选
第二十六条（节选）　矿山采选等生产用水应当优先使用采矿排水。
行动优先性核对
-/
def check_bbd6fd231906_26 : Rule := ⟨"矿山采选等生产用水", .priority, "优先", "使用采矿排水"⟩
theorem rule_bbd6fd231906_26 (e : Evidence) :
    review check_bbd6fd231906_26 e = .met ↔ fulfilled check_bbd6fd231906_26 e :=
  met_iff check_bbd6fd231906_26 e
example : tests check_bbd6fd231906_26 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd5e981c26
原文节选
第十二条（节选）　血防区的农场、渔场、林场、自然保护区管理机构，应当根据所在地的市、县人民政府的血防计划做好血防工作。
行动与明示依据核对
-/
def check_8719fa7cbd7e_12 : Rule := ⟨"血防区的农场、渔场、林场、自然保护区管理机构，", .reference, "根据所在地的市、县人民政府的血防计划", "做好血防工作"⟩
theorem rule_8719fa7cbd7e_12 (e : Evidence) :
    review check_8719fa7cbd7e_12 e = .met ↔ fulfilled check_8719fa7cbd7e_12 e :=
  met_iff check_8719fa7cbd7e_12 e
example : tests check_8719fa7cbd7e_12 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831be4c1525fca
原文节选
第十六条（节选）　新建、改建铁路与道路、轨道交通、河（航）道、渡槽、综合管廊、管线等设施交叉，应当按照技术规范设置立体交叉设施及其附属安全设施。
行动与明示依据核对
-/
def check_312269b9ddcc_16 : Rule := ⟨"新建、改建铁路与道路、轨道交通、河（航）道、渡槽、综合管廊、管线等设施交叉，", .reference, "按照技术规范", "设置立体交叉设施及其附属安全设施"⟩
theorem rule_312269b9ddcc_16 (e : Evidence) :
    review check_312269b9ddcc_16 e = .met ↔ fulfilled check_312269b9ddcc_16 e :=
  met_iff check_312269b9ddcc_16 e
example : tests check_312269b9ddcc_16 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安徽省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831be4c1525fca
原文节选
第十九条（节选）　铁路线路两侧应当依法设立铁路线路安全保护区。
行动合法性核对
-/
def check_312269b9ddcc_19 : Rule := ⟨"铁路线路两侧", .lawful, "依法", "设立铁路线路安全保护区"⟩
theorem rule_312269b9ddcc_19 (e : Evidence) :
    review check_312269b9ddcc_19 e = .met ↔ fulfilled check_312269b9ddcc_19 e :=
  met_iff check_312269b9ddcc_19 e
example : tests check_312269b9ddcc_19 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
