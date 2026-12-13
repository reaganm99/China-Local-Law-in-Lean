import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《天津市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ea884aa2085
原文节选
第四十六条（节选）　违反本条例规定，利用财政资金设立的科技项目的承担者无正当理由未提交科技报告、未汇交科技成果及相关知识产权信息，或者未按照规定时间开展科技成果转化工作的，由政府有关主管部门、管理机构责令改正；
责令改正事项核对
-/
def check_6fa23c517bf7_46 : Rule :=
  ⟨"违反本条例规定，利用财政资金设立的科技项目的承担者无正当理由未提交科技报告、未汇交科技成果及相关知识产权信息，或者未按照规定时间开展科技成果转化工作的", "政府有关主管部门、管理机构", "改正", .unspecified⟩
theorem rule_6fa23c517bf7_46 (e : Evidence) :
    review check_6fa23c517bf7_46 e = .matched ↔ confirmed check_6fa23c517bf7_46 e :=
  matched_iff check_6fa23c517bf7_46 e
example : tests check_6fa23c517bf7_46 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《天津市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a9fe1a2f09
原文节选
第二十五条（节选）　违反本条例第十二条、第十三条规定，不建立有关集体资产管理制度的，由乡、镇人民政府或者农村集体资产管理工作行政主管部门责令改正。
责令改正事项核对
-/
def check_3983896a840e_25 : Rule :=
  ⟨"违反本条例第十二条、第十三条规定，不建立有关集体资产管理制度的", "乡、镇人民政府或者农村集体资产管理工作行政主管部门", "改正", .unspecified⟩
theorem rule_3983896a840e_25 (e : Evidence) :
    review check_3983896a840e_25 e = .matched ↔ confirmed check_3983896a840e_25 e :=
  matched_iff check_3983896a840e_25 e
example : tests check_3983896a840e_25 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《天津市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8e9144b21d00
原文节选
第七十六条（节选）　擅自将农民集体所有的土地通过出让、转让使用权或者出租等方式用于非农业建设，或者违反本条例规定，将集体经营性建设用地通过出让、出租等方式交由单位或者个人使用的，由规划资源部门责令限期改正，
责令限期改正事项核对
-/
def check_a4b35057b5bb_76 : Rule :=
  ⟨"擅自将农民集体所有的土地通过出让、转让使用权或者出租等方式用于非农业建设，或者违反本条例规定，将集体经营性建设用地通过出让、出租等方式交由单位或者个人使用的", "规划资源部门", "改正", .deadline⟩
theorem rule_a4b35057b5bb_76 (e : Evidence) :
    review check_a4b35057b5bb_76 e = .matched ↔ confirmed check_a4b35057b5bb_76 e :=
  matched_iff check_a4b35057b5bb_76 e
example : tests check_a4b35057b5bb_76 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《天津市实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016835a14e09080a
原文节选
第四十五条（节选）　农业、林业主管部门以及其他负有相关职责的部门，未依照相关法律法规以及本办法规定履行职责的，由本级人民政府责令改正，
责令改正事项核对
-/
def check_cde4d7109e23_45 : Rule :=
  ⟨"农业、林业主管部门以及其他负有相关职责的部门，未依照相关法律法规以及本办法规定履行职责的", "本级人民政府", "改正", .unspecified⟩
theorem rule_cde4d7109e23_45 (e : Evidence) :
    review check_cde4d7109e23_45 e = .matched ↔ confirmed check_cde4d7109e23_45 e :=
  matched_iff check_cde4d7109e23_45 e
example : tests check_cde4d7109e23_45 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《天津市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da83d71969
原文节选
第三十二条（节选）　违反本条例第十四条规定，非经法定程序擅自撤销文物保护单位的，由市或者区、县文物行政管理部门责令改正，
责令改正事项核对
-/
def check_1168d93fa383_32 : Rule :=
  ⟨"违反本条例第十四条规定，非经法定程序擅自撤销文物保护单位的", "市或者区、县文物行政管理部门", "改正", .unspecified⟩
theorem rule_1168d93fa383_32 (e : Evidence) :
    review check_1168d93fa383_32 e = .matched ↔ confirmed check_1168d93fa383_32 e :=
  matched_iff check_1168d93fa383_32 e
example : tests check_1168d93fa383_32 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《天津市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a156a6a14a3ce3
原文节选
第七十四条（节选）　各级人民政府和有关部门违反本条例规定，不履行或者不正确履行法定职责的，由其上级行政机关责令改正；
责令改正事项核对
-/
def check_17aebc376d83_74 : Rule :=
  ⟨"各级人民政府和有关部门违反本条例规定，不履行或者不正确履行法定职责的", "其上级行政机关", "改正", .unspecified⟩
theorem rule_17aebc376d83_74 (e : Evidence) :
    review check_17aebc376d83_74 e = .matched ↔ confirmed check_17aebc376d83_74 e :=
  matched_iff check_17aebc376d83_74 e
example : tests check_17aebc376d83_74 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
