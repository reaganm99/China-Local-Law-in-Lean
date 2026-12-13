import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《遂宁市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b31f2d75c66
原文节选
第十六条（节选）　市场开办者、场内经营者和有关部门，应当履行下列食品安全责任：（一）市场开办者建立食用农产品抽样检验制度，查验留存食用农产品购货凭证、承诺达标合格证等合格证明文件；对无相关凭证或者证明文件的进行抽样检验或者快速检测；（二）市场开办者定期检查农贸市场是否存在过期、变质、伪劣食品，发现食品安全违法行为应当及时制止，并向有关部门报告；
按引导语核对前两项义务
-/
def check_e89975e9bbcb_16 : Rule :=
  ⟨"市场开办者、场内经营者和有关部门，应当履行下列食品安全责任", .must, "市场开办者建立食用农产品抽样检验制度，查验留存食用农产品购货凭证、承诺达标合格证等合格证明文件；对无相关凭证或者证明文件的进行抽样检验或者快速检测", "市场开办者定期检查农贸市场是否存在过期、变质、伪劣食品，发现食品安全违法行为应当及时制止，并向有关部门报告"⟩
theorem rule_e89975e9bbcb_16 (e : Evidence) (i : Position) :
    review check_e89975e9bbcb_16 e i = .fulfilled ↔
    e.applies check_e89975e9bbcb_16 i (words check_e89975e9bbcb_16 i) = .yes ∧
    e.fact check_e89975e9bbcb_16 i (words check_e89975e9bbcb_16 i) = .yes :=
  positive_iff check_e89975e9bbcb_16 e i
example : tests check_e89975e9bbcb_16 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《遂宁市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b31f2d75c66
原文节选
第十七条（节选）　市场开办者、场内经营者和有关部门，应当履行下列市容环境卫生责任：（一）市场开办者保持农贸市场通道畅通，制止占道经营、跨门经营等现象；（二）市场开办者保持农贸市场容貌美观，制止擅自涂写、刻画、张贴、悬挂、搭建等现象；
按引导语核对前两项义务
-/
def check_e89975e9bbcb_17 : Rule :=
  ⟨"市场开办者、场内经营者和有关部门，应当履行下列市容环境卫生责任", .must, "市场开办者保持农贸市场通道畅通，制止占道经营、跨门经营等现象", "市场开办者保持农贸市场容貌美观，制止擅自涂写、刻画、张贴、悬挂、搭建等现象"⟩
theorem rule_e89975e9bbcb_17 (e : Evidence) (i : Position) :
    review check_e89975e9bbcb_17 e i = .fulfilled ↔
    e.applies check_e89975e9bbcb_17 i (words check_e89975e9bbcb_17 i) = .yes ∧
    e.fact check_e89975e9bbcb_17 i (words check_e89975e9bbcb_17 i) = .yes :=
  positive_iff check_e89975e9bbcb_17 e i
example : tests check_e89975e9bbcb_17 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《遂宁市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b31f2d75c66
原文节选
第十八条（节选）　市场开办者、场内经营者和有关部门（机构），应当履行下列公共安全责任：（一）市场开办者定期进行安全事故隐患排查治理，开展安全培训和应急演练，及时制止危害公共安全的行为；（二）市场开办者加强农贸市场建（构）筑物和特种设备的安全管理，确保正常使用；
按引导语核对前两项义务
-/
def check_e89975e9bbcb_18 : Rule :=
  ⟨"市场开办者、场内经营者和有关部门（机构），应当履行下列公共安全责任", .must, "市场开办者定期进行安全事故隐患排查治理，开展安全培训和应急演练，及时制止危害公共安全的行为", "市场开办者加强农贸市场建（构）筑物和特种设备的安全管理，确保正常使用"⟩
theorem rule_e89975e9bbcb_18 (e : Evidence) (i : Position) :
    review check_e89975e9bbcb_18 e i = .fulfilled ↔
    e.applies check_e89975e9bbcb_18 i (words check_e89975e9bbcb_18 i) = .yes ∧
    e.fact check_e89975e9bbcb_18 i (words check_e89975e9bbcb_18 i) = .yes :=
  positive_iff check_e89975e9bbcb_18 e i
example : tests check_e89975e9bbcb_18 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《遂宁市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b31f2d75c66
原文节选
第二十八条（节选）　市场开办者、场内经营者违反本条例第十七条规定，按照下列规定处罚：（一）市场开办者未履行第一项至第四项规定责任，农贸市场容貌秩序、环境卫生未达到有关标准的，由城管执法部门予以警告，责令改正；拒不改正的，处五百元以上二千元以下罚款；（二）场内经营者违反第五项规定，擅自涂写、刻画或者张贴宣传品的，由城管执法部门责令改正或者限期清除；拒不改正或者逾期未清除的，处五十元以上二百元以下罚款；
按引导语核对前两项的归属
-/
def check_e89975e9bbcb_28 : Rule :=
  ⟨"市场开办者、场内经营者违反本条例第十七条规定，按照下列规定处罚", .member, "市场开办者未履行第一项至第四项规定责任，农贸市场容貌秩序、环境卫生未达到有关标准的，由城管执法部门予以警告，责令改正；拒不改正的，处五百元以上二千元以下罚款", "场内经营者违反第五项规定，擅自涂写、刻画或者张贴宣传品的，由城管执法部门责令改正或者限期清除；拒不改正或者逾期未清除的，处五十元以上二百元以下罚款"⟩
theorem rule_e89975e9bbcb_28 (e : Evidence) (i : Position) :
    review check_e89975e9bbcb_28 e i = .listed ↔
    e.applies check_e89975e9bbcb_28 i (words check_e89975e9bbcb_28 i) = .yes ∧
    e.fact check_e89975e9bbcb_28 i (words check_e89975e9bbcb_28 i) = .yes :=
  positive_iff check_e89975e9bbcb_28 e i
example : tests check_e89975e9bbcb_28 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《遂宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427dc0735481
原文节选
第三十一条（节选）　本节所称违法建设，是指违反城乡规划法律法规规定的下列情形：（一）未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的；（二）未经批准进行临时建设或者未按照批准内容进行临时建设的；
按引导语核对前两项的归属
-/
def check_7a4e2b8569ae_31 : Rule :=
  ⟨"本节所称违法建设，是指违反城乡规划法律法规规定的下列情形", .member, "未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的", "未经批准进行临时建设或者未按照批准内容进行临时建设的"⟩
theorem rule_7a4e2b8569ae_31 (e : Evidence) (i : Position) :
    review check_7a4e2b8569ae_31 e i = .listed ↔
    e.applies check_7a4e2b8569ae_31 i (words check_7a4e2b8569ae_31 i) = .yes ∧
    e.fact check_7a4e2b8569ae_31 i (words check_7a4e2b8569ae_31 i) = .yes :=
  positive_iff check_7a4e2b8569ae_31 e i
example : tests check_7a4e2b8569ae_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《遂宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175641749e82f1c
原文节选
第九条（节选）　倡导下列行为：（一）见义勇为，参加抢险救灾救人，依法制止违法犯罪行为；（二）积极参加扶贫济困、助老助残、社区服务、环境保护等活动；
按引导语核对前两项的归属
-/
def check_5414b83900be_9 : Rule :=
  ⟨"倡导下列行为", .member, "见义勇为，参加抢险救灾救人，依法制止违法犯罪行为", "积极参加扶贫济困、助老助残、社区服务、环境保护等活动"⟩
theorem rule_5414b83900be_9 (e : Evidence) (i : Position) :
    review check_5414b83900be_9 e i = .listed ↔
    e.applies check_5414b83900be_9 i (words check_5414b83900be_9 i) = .yes ∧
    e.fact check_5414b83900be_9 i (words check_5414b83900be_9 i) = .yes :=
  positive_iff check_5414b83900be_9 e i
example : tests check_5414b83900be_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《遂宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175641749e82f1c
原文节选
第十条（节选）　维护公共场所秩序，遵守下列规范：（一）着装整洁，举止得体；（二）轻声接打电话，不高声喧哗，不说粗话脏话；
按引导语核对前两项的归属
-/
def check_5414b83900be_10 : Rule :=
  ⟨"维护公共场所秩序，遵守下列规范", .member, "着装整洁，举止得体", "轻声接打电话，不高声喧哗，不说粗话脏话"⟩
theorem rule_5414b83900be_10 (e : Evidence) (i : Position) :
    review check_5414b83900be_10 e i = .listed ↔
    e.applies check_5414b83900be_10 i (words check_5414b83900be_10 i) = .yes ∧
    e.fact check_5414b83900be_10 i (words check_5414b83900be_10 i) = .yes :=
  positive_iff check_5414b83900be_10 e i
example : tests check_5414b83900be_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《遂宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175641749e82f1c
原文节选
第十一条（节选）　维护公共环境卫生，遵守下列规范：（一）分类投放生活垃圾；（二）维护公共场所干净、整洁、有序；
按引导语核对前两项的归属
-/
def check_5414b83900be_11 : Rule :=
  ⟨"维护公共环境卫生，遵守下列规范", .member, "分类投放生活垃圾", "维护公共场所干净、整洁、有序"⟩
theorem rule_5414b83900be_11 (e : Evidence) (i : Position) :
    review check_5414b83900be_11 e i = .listed ↔
    e.applies check_5414b83900be_11 i (words check_5414b83900be_11 i) = .yes ∧
    e.fact check_5414b83900be_11 i (words check_5414b83900be_11 i) = .yes :=
  positive_iff check_5414b83900be_11 e i
example : tests check_5414b83900be_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《遂宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175641749e82f1c
原文节选
第十七条（节选）　在交通出行方面，重点治理下列不文明行为：（一）驾驶机动车行经人行横道时未减速或者未停车让行；（二）驾驶机动车接打手持电话、利用手持电话上网、查看与发送信息或者观看视频；
按引导语核对前两项的归属
-/
def check_5414b83900be_17 : Rule :=
  ⟨"在交通出行方面，重点治理下列不文明行为", .member, "驾驶机动车行经人行横道时未减速或者未停车让行", "驾驶机动车接打手持电话、利用手持电话上网、查看与发送信息或者观看视频"⟩
theorem rule_5414b83900be_17 (e : Evidence) (i : Position) :
    review check_5414b83900be_17 e i = .listed ↔
    e.applies check_5414b83900be_17 i (words check_5414b83900be_17 i) = .yes ∧
    e.fact check_5414b83900be_17 i (words check_5414b83900be_17 i) = .yes :=
  positive_iff check_5414b83900be_17 e i
example : tests check_5414b83900be_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《遂宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175641749e82f1c
原文节选
第二十条（节选）　国家机关应当在文明行为促进工作中率先垂范：（一）在制定经济社会政策、重大改革措施以及与群众利益密切相关政策时，广泛听取意见，兼顾各方利益，体现社会文明进步的要求；（二）坚持诚实信用原则，在债务融资、政府采购、招标投标等市场交易领域严格履行约定义务；
按引导语核对前两项的归属
-/
def check_5414b83900be_20 : Rule :=
  ⟨"国家机关应当在文明行为促进工作中率先垂范", .member, "在制定经济社会政策、重大改革措施以及与群众利益密切相关政策时，广泛听取意见，兼顾各方利益，体现社会文明进步的要求", "坚持诚实信用原则，在债务融资、政府采购、招标投标等市场交易领域严格履行约定义务"⟩
theorem rule_5414b83900be_20 (e : Evidence) (i : Position) :
    review check_5414b83900be_20 e i = .listed ↔
    e.applies check_5414b83900be_20 i (words check_5414b83900be_20 i) = .yes ∧
    e.fact check_5414b83900be_20 i (words check_5414b83900be_20 i) = .yes :=
  positive_iff check_5414b83900be_20 e i
example : tests check_5414b83900be_20 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
