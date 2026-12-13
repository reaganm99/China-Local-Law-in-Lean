import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《长春市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841896792b3267
原文节选
第五十七条（节选）　本市建立大科学家创新创业专业化服务体系。
制度建设动作核对
-/
def check_fd0676113048_57 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "大科学家创新创业专业化服务体系"⟩
theorem rule_fd0676113048_57 (e : Evidence) :
    review check_fd0676113048_57 e = .matched ↔ confirmed check_fd0676113048_57 e :=
  matched_iff check_fd0676113048_57 e
example : tests check_fd0676113048_57 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《长春市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941098681647e2
原文节选
第四条（节选）　本市建立健全党委领导、政府统筹、部门联动、多方参与、社会监督的历史文化名城保护工作机制。
制度建立和完善分项核对
-/
def check_f7ea3c4dc2b8_4 : Rule :=
  ⟨"本市", .stated, "", .establish, (some .strengthen), "党委领导、政府统筹、部门联动、多方参与、社会监督的历史文化名城保护工作机制"⟩
theorem rule_f7ea3c4dc2b8_4 (e : Evidence) :
    review check_f7ea3c4dc2b8_4 e = .matched ↔ confirmed check_f7ea3c4dc2b8_4 e :=
  matched_iff check_f7ea3c4dc2b8_4 e
example : tests check_f7ea3c4dc2b8_4 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《长春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8349038c8
原文节选
第十条（节选）　城乡规划管理实行建设项目选址意见书、建设用地规划许可证、建设工程规划许可证、乡村建设规划许可证制度。
制度运行与推行核对
-/
def check_5152916e18a2_10 : Rule :=
  ⟨"城乡规划管理", .stated, "", .operate, none, "建设项目选址意见书、建设用地规划许可证、建设工程规划许可证、乡村建设规划许可证制度"⟩
theorem rule_5152916e18a2_10 (e : Evidence) :
    review check_5152916e18a2_10 e = .matched ↔ confirmed check_5152916e18a2_10 e :=
  matched_iff check_5152916e18a2_10 e
example : tests check_5152916e18a2_10 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《长春市城市公共汽电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f05fcd425f10
原文节选
第十四条（节选）　城市公共汽电车客运经营实行行政许可制度。
制度运行与推行核对
-/
def check_73c706626289_14 : Rule :=
  ⟨"城市公共汽电车客运经营", .stated, "", .operate, none, "行政许可制度"⟩
theorem rule_73c706626289_14 (e : Evidence) :
    review check_73c706626289_14 e = .matched ↔ confirmed check_73c706626289_14 e :=
  matched_iff check_73c706626289_14 e
example : tests check_73c706626289_14 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《长春市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017278a68633747f
原文节选
第三十九条（节选）　本市实行城市管理网格化管理机制。
制度运行与推行核对
-/
def check_0b4d06f02c98_39 : Rule :=
  ⟨"本市", .stated, "", .operate, none, "城市管理网格化管理机制"⟩
theorem rule_0b4d06f02c98_39 (e : Evidence) :
    review check_0b4d06f02c98_39 e = .matched ↔ confirmed check_0b4d06f02c98_39 e :=
  matched_iff check_0b4d06f02c98_39 e
example : tests check_0b4d06f02c98_39 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《长春市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191742fbe587702
原文节选
第九条（节选）　巡游出租汽车经营实行行政许可制度。
制度运行与推行核对
-/
def check_b03e8c085231_9 : Rule :=
  ⟨"巡游出租汽车经营", .stated, "", .operate, none, "行政许可制度"⟩
theorem rule_b03e8c085231_9 (e : Evidence) :
    review check_b03e8c085231_9 e = .matched ↔ confirmed check_b03e8c085231_9 e :=
  matched_iff check_b03e8c085231_9 e
example : tests check_b03e8c085231_9 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《长春市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4445c7e1a
原文节选
第五条（节选）　市容和环境卫生工作实行属地管理，
制度运行与推行核对
-/
def check_19bd959a2791_5 : Rule :=
  ⟨"市容和环境卫生工作", .stated, "", .operate, none, "属地管理"⟩
theorem rule_19bd959a2791_5 (e : Evidence) :
    review check_19bd959a2791_5 e = .matched ↔ confirmed check_19bd959a2791_5 e :=
  matched_iff check_19bd959a2791_5 e
example : tests check_19bd959a2791_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《长春市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4445c7e1a
原文节选
第十条（节选）　市容和环境卫生主管部门建立有奖举报制度，
制度建设动作核对
-/
def check_19bd959a2791_10 : Rule :=
  ⟨"市容和环境卫生主管部门", .stated, "", .establish, none, "有奖举报制度"⟩
theorem rule_19bd959a2791_10 (e : Evidence) :
    review check_19bd959a2791_10 e = .matched ↔ confirmed check_19bd959a2791_10 e :=
  matched_iff check_19bd959a2791_10 e
example : tests check_19bd959a2791_10 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《长春市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232
原文节选
第五十一条（节选）　本市实行科技人才分类评价制度，
制度运行与推行核对
-/
def check_61cff7ee9619_51 : Rule :=
  ⟨"本市", .stated, "", .operate, none, "科技人才分类评价制度"⟩
theorem rule_61cff7ee9619_51 (e : Evidence) :
    review check_61cff7ee9619_51 e = .matched ↔ confirmed check_61cff7ee9619_51 e :=
  matched_iff check_61cff7ee9619_51 e
example : tests check_61cff7ee9619_51 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《长春市辽河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a3850ec542d
原文节选
第十一条（节选）　长春市与四平市、辽源市共同建立健全流域司法工作协作机制，
制度建立和完善分项核对
-/
def check_a5f58f2ad871_11 : Rule :=
  ⟨"长春市与四平市、辽源市", .stated, "共同", .establish, (some .strengthen), "流域司法工作协作机制"⟩
theorem rule_a5f58f2ad871_11 (e : Evidence) :
    review check_a5f58f2ad871_11 e = .matched ↔ confirmed check_a5f58f2ad871_11 e :=
  matched_iff check_a5f58f2ad871_11 e
example : tests check_a5f58f2ad871_11 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《长春高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814342154d1
原文节选
第四十五条（节选）　高新区内的高新技术企业和项目用地可以实行国有土地租赁制度，
制度运行与推行核对
-/
def check_4604e8b75234_45 : Rule :=
  ⟨"高新区内的高新技术企业和项目用地", .option, "", .operate, none, "国有土地租赁制度"⟩
theorem rule_4604e8b75234_45 (e : Evidence) :
    review check_4604e8b75234_45 e = .matched ↔ confirmed check_4604e8b75234_45 e :=
  matched_iff check_4604e8b75234_45 e
example : tests check_4604e8b75234_45 =
    [.matched, .outside, .pending, .unused, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .unused, .matched, .matched] := by rfl

end LocalLaw.Supplement
