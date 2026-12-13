import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《江西省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9950edf0872
原文节选
第四条（节选）　县级以上人民政府对产品质量实行监督检查制度。
制度运行与推行核对
-/
def check_4fa737f7272e_4 : Rule :=
  ⟨"县级以上人民政府对产品质量", .stated, "", .operate, none, "监督检查制度"⟩
theorem rule_4fa737f7272e_4 (e : Evidence) :
    review check_4fa737f7272e_4 e = .matched ↔ confirmed check_4fa737f7272e_4 e :=
  matched_iff check_4fa737f7272e_4 e
example : tests check_4fa737f7272e_4 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《江西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac8c62b249d
原文节选
第二十五条（节选）　县级以上人民政府建立健全覆盖城乡的公共就业服务体系，
制度建立和完善分项核对
-/
def check_57e3d3b5b0ff_25 : Rule :=
  ⟨"县级以上人民政府", .stated, "", .establish, (some .strengthen), "覆盖城乡的公共就业服务体系"⟩
theorem rule_57e3d3b5b0ff_25 (e : Evidence) :
    review check_57e3d3b5b0ff_25 e = .matched ↔ confirmed check_57e3d3b5b0ff_25 e :=
  matched_iff check_57e3d3b5b0ff_25 e
example : tests check_57e3d3b5b0ff_25 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《江西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac8c62b249d
原文节选
第三十五条（节选）　县级以上人民政府建立失业预警制度，
制度建设动作核对
-/
def check_57e3d3b5b0ff_35 : Rule :=
  ⟨"县级以上人民政府", .stated, "", .establish, none, "失业预警制度"⟩
theorem rule_57e3d3b5b0ff_35 (e : Evidence) :
    review check_57e3d3b5b0ff_35 e = .matched ↔ confirmed check_57e3d3b5b0ff_35 e :=
  matched_iff check_57e3d3b5b0ff_35 e
example : tests check_57e3d3b5b0ff_35 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《江西省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652b09ebf3ac8
原文节选
第七条（节选）　平安建设实行领导责任制。
制度运行与推行核对
-/
def check_27be0a16f300_7 : Rule :=
  ⟨"平安建设", .stated, "", .operate, none, "领导责任制"⟩
theorem rule_27be0a16f300_7 (e : Evidence) :
    review check_27be0a16f300_7 e = .matched ↔ confirmed check_27be0a16f300_7 e :=
  matched_iff check_27be0a16f300_7 e
example : tests check_27be0a16f300_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《江西省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d999ff6208ac
原文节选
第六条（节选）　广播电视行政执法工作实行稽查制度。
制度运行与推行核对
-/
def check_3c7c0a43d31e_6 : Rule :=
  ⟨"广播电视行政执法工作", .stated, "", .operate, none, "稽查制度"⟩
theorem rule_3c7c0a43d31e_6 (e : Evidence) :
    review check_3c7c0a43d31e_6 e = .matched ↔ confirmed check_3c7c0a43d31e_6 e :=
  matched_iff check_3c7c0a43d31e_6 e
example : tests check_3c7c0a43d31e_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《江西省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d999ff6208ac
原文节选
第二十八条（节选）　广播电视节目和电视剧的制作实行许可证制度。
制度运行与推行核对
-/
def check_3c7c0a43d31e_28 : Rule :=
  ⟨"广播电视节目和电视剧的制作", .stated, "", .operate, none, "许可证制度"⟩
theorem rule_3c7c0a43d31e_28 (e : Evidence) :
    review check_3c7c0a43d31e_28 e = .matched ↔ confirmed check_3c7c0a43d31e_28 e :=
  matched_iff check_3c7c0a43d31e_28 e
example : tests check_3c7c0a43d31e_28 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《江西省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a54e59c54e61
原文节选
第四条（节选）　省人民政府住房和城乡建设主管部门对全省的建筑活动实施统一监督管理。
制度运行与推行核对
-/
def check_8d837087e819_4 : Rule :=
  ⟨"省人民政府住房和城乡建设主管部门对全省的建筑活动", .stated, "", .implement, none, "统一监督管理"⟩
theorem rule_8d837087e819_4 (e : Evidence) :
    review check_8d837087e819_4 e = .matched ↔ confirmed check_8d837087e819_4 e :=
  matched_iff check_8d837087e819_4 e
example : tests check_8d837087e819_4 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《江西省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a54e59c54e61
原文节选
第十四条（节选）　建筑工程实行监理制度。
制度运行与推行核对
-/
def check_8d837087e819_14 : Rule :=
  ⟨"建筑工程", .stated, "", .operate, none, "监理制度"⟩
theorem rule_8d837087e819_14 (e : Evidence) :
    review check_8d837087e819_14 e = .matched ↔ confirmed check_8d837087e819_14 e :=
  matched_iff check_8d837087e819_14 e
example : tests check_8d837087e819_14 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《江西省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a54e59c54e61
原文节选
第二十一条（节选）　建筑工程实行质量监督制度。
制度运行与推行核对
-/
def check_8d837087e819_21 : Rule :=
  ⟨"建筑工程", .stated, "", .operate, none, "质量监督制度"⟩
theorem rule_8d837087e819_21 (e : Evidence) :
    review check_8d837087e819_21 e = .matched ↔ confirmed check_8d837087e819_21 e :=
  matched_iff check_8d837087e819_21 e
example : tests check_8d837087e819_21 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《江西省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0dcfef3ae2
原文节选
第十三条（节选）　主要林木实行品种审定制度。
制度运行与推行核对
-/
def check_061885a49bbc_13 : Rule :=
  ⟨"主要林木", .stated, "", .operate, none, "品种审定制度"⟩
theorem rule_061885a49bbc_13 (e : Evidence) :
    review check_061885a49bbc_13 e = .matched ↔ confirmed check_061885a49bbc_13 e :=
  matched_iff check_061885a49bbc_13 e
example : tests check_061885a49bbc_13 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《江西省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21c366b2a44a6
原文节选
第三十一条（节选）　本省健全知识产权保护跨区域跨部门协作机制，
制度建设动作核对
-/
def check_5d38638ae8f6_31 : Rule :=
  ⟨"本省", .stated, "", .strengthen, none, "知识产权保护跨区域跨部门协作机制"⟩
theorem rule_5d38638ae8f6_31 (e : Evidence) :
    review check_5d38638ae8f6_31 e = .matched ↔ confirmed check_5d38638ae8f6_31 e :=
  matched_iff check_5d38638ae8f6_31 e
example : tests check_5d38638ae8f6_31 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《江西省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21c366b2a44a6
原文节选
第四十四条（节选）　本省健全调解、仲裁、行政裁决、行政复议、诉讼等多元化纠纷解决机制，
制度建设动作核对
-/
def check_5d38638ae8f6_44 : Rule :=
  ⟨"本省", .stated, "", .strengthen, none, "调解、仲裁、行政裁决、行政复议、诉讼等多元化纠纷解决机制"⟩
theorem rule_5d38638ae8f6_44 (e : Evidence) :
    review check_5d38638ae8f6_44 e = .matched ↔ confirmed check_5d38638ae8f6_44 e :=
  matched_iff check_5d38638ae8f6_44 e
example : tests check_5d38638ae8f6_44 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《江西省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc1136eb3402
原文节选
第三条（节选）　对水资源依法实行取水许可制度和有偿使用制度。
制度运行与推行核对
-/
def check_a0bbe7789089_3 : Rule :=
  ⟨"对水资源", .stated, "依法", .operate, none, "取水许可制度和有偿使用制度"⟩
theorem rule_a0bbe7789089_3 (e : Evidence) :
    review check_a0bbe7789089_3 e = .matched ↔ confirmed check_a0bbe7789089_3 e :=
  matched_iff check_a0bbe7789089_3 e
example : tests check_a0bbe7789089_3 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《江西省电信条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0772b63aa0
原文节选
第十三条（节选）　省通信管理机构依法对本省行政区域内互联网协议地址备案活动实施监督管理。
制度运行与推行核对
-/
def check_e12f1ac97a7b_13 : Rule :=
  ⟨"省通信管理机构依法对本省行政区域内互联网协议地址备案活动", .stated, "", .implement, none, "监督管理"⟩
theorem rule_e12f1ac97a7b_13 (e : Evidence) :
    review check_e12f1ac97a7b_13 e = .matched ↔ confirmed check_e12f1ac97a7b_13 e :=
  matched_iff check_e12f1ac97a7b_13 e
example : tests check_e12f1ac97a7b_13 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《江西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef13e72ee7
原文节选
第十三条（节选）　矿产资源勘查、开采实行许可证制度。
制度运行与推行核对
-/
def check_bf45389dc0e3_13 : Rule :=
  ⟨"矿产资源勘查、开采", .stated, "", .operate, none, "许可证制度"⟩
theorem rule_bf45389dc0e3_13 (e : Evidence) :
    review check_bf45389dc0e3_13 e = .matched ↔ confirmed check_bf45389dc0e3_13 e :=
  matched_iff check_bf45389dc0e3_13 e
example : tests check_bf45389dc0e3_13 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《江西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef13e72ee7
原文节选
第三十条（节选）　网上拍卖、挂牌实行竞买人资格后审制度，
制度运行与推行核对
-/
def check_bf45389dc0e3_30 : Rule :=
  ⟨"网上拍卖、挂牌", .stated, "", .operate, none, "竞买人资格后审制度"⟩
theorem rule_bf45389dc0e3_30 (e : Evidence) :
    review check_bf45389dc0e3_30 e = .matched ↔ confirmed check_bf45389dc0e3_30 e :=
  matched_iff check_bf45389dc0e3_30 e
example : tests check_bf45389dc0e3_30 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《江西省科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a5d4e120877
原文节选
第十二条（节选）　本省建立和完善科研攻关协调机制，
制度建立和完善分项核对
-/
def check_c0971a342a03_12 : Rule :=
  ⟨"本省", .stated, "", .establish, (some .improve), "科研攻关协调机制"⟩
theorem rule_c0971a342a03_12 (e : Evidence) :
    review check_c0971a342a03_12 e = .matched ↔ confirmed check_c0971a342a03_12 e :=
  matched_iff check_c0971a342a03_12 e
example : tests check_c0971a342a03_12 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .matched, .notMatched, .matched, .matched, .matched] := by rfl

/- 《江西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128701be42e38
原文节选
第十五条（节选）　股份合作企业实行职工大会和股东大会合一的制度，
制度运行与推行核对
-/
def check_05dc7d1961b0_15 : Rule :=
  ⟨"股份合作企业", .stated, "", .operate, none, "职工大会和股东大会合一的制度"⟩
theorem rule_05dc7d1961b0_15 (e : Evidence) :
    review check_05dc7d1961b0_15 e = .matched ↔ confirmed check_05dc7d1961b0_15 e :=
  matched_iff check_05dc7d1961b0_15 e
example : tests check_05dc7d1961b0_15 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《鄱阳湖生态经济区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d9ba080aa8
原文节选
第四十八条（节选）　在鄱阳湖生态经济区内实行矿产资源勘查、开采规划分区制度。
制度运行与推行核对
-/
def check_ec50cc93b5b7_48 : Rule :=
  ⟨"在鄱阳湖生态经济区内", .stated, "", .operate, none, "矿产资源勘查、开采规划分区制度"⟩
theorem rule_ec50cc93b5b7_48 (e : Evidence) :
    review check_ec50cc93b5b7_48 e = .matched ↔ confirmed check_ec50cc93b5b7_48 e :=
  matched_iff check_ec50cc93b5b7_48 e
example : tests check_ec50cc93b5b7_48 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
