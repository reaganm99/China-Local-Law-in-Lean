import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《长沙市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad87bed31c67
原文节选
第四十四条（节选）　立法规划和立法计划在实施过程中需要部分调整的，由主任会议决定。
决定审批主体
-/
def check_d3f3ca786257_44 : Rule := ⟨"立法规划和立法计划在实施过程中需要部分调整的，", "主任会议", .decide, "决定", false, false⟩
theorem rule_d3f3ca786257_44 (e : Evidence) :
    review check_d3f3ca786257_44 e = .missing ↔ gap check_d3f3ca786257_44 e :=
  gap_iff check_d3f3ca786257_44 e
example : tests check_d3f3ca786257_44 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《长沙市人民代表大会常务委员会立法听证办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ebb183926
原文节选
第六条（节选）　常务委员会举行听证会，由主任会议决定。
决定审批主体
-/
def check_159bd244cdb1_6 : Rule := ⟨"常务委员会举行听证会，", "主任会议", .decide, "决定", false, false⟩
theorem rule_159bd244cdb1_6 (e : Evidence) :
    review check_159bd244cdb1_6 e = .missing ↔ gap check_159bd244cdb1_6 e :=
  gap_iff check_159bd244cdb1_6 e
example : tests check_159bd244cdb1_6 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《长沙市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a45045ff6d3c
原文节选
第十三条（节选）　结算水表在户外的，结算水表端口前（含结算水表）的供水设施由城市公共供水企业负责管理和维护，
办理管理主体
-/
def check_d905177eea96_13 : Rule := ⟨"结算水表在户外的，结算水表端口前（含结算水表）的供水设施", "城市公共供水企业", .administer, "负责管理和维护", false, false⟩
theorem rule_d905177eea96_13 (e : Evidence) :
    review check_d905177eea96_13 e = .missing ↔ gap check_d905177eea96_13 e :=
  gap_iff check_d905177eea96_13 e
example : tests check_d905177eea96_13 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《长沙市城市公共客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d8efa5ed6
原文节选
第十七条（节选）　城市公共客运站点名称由公共客运管理机构确定，
决定审批主体
-/
def check_186f49e2f736_17 : Rule := ⟨"城市公共客运站点名称", "公共客运管理机构", .decide, "确定", false, false⟩
theorem rule_186f49e2f736_17 (e : Evidence) :
    review check_186f49e2f736_17 e = .missing ↔ gap check_186f49e2f736_17 e :=
  gap_iff check_186f49e2f736_17 e
example : tests check_186f49e2f736_17 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《长沙市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24be88718da
原文节选
第十七条（节选）　景观照明设施的使用、维护由城市管理部门负责监督管理。
办理管理主体
-/
def check_936d43f730bf_17 : Rule := ⟨"景观照明设施的使用、维护", "城市管理部门", .administer, "负责监督管理", false, false⟩
theorem rule_936d43f730bf_17 (e : Evidence) :
    review check_936d43f730bf_17 e = .missing ↔ gap check_936d43f730bf_17 e :=
  gap_iff check_936d43f730bf_17 e
example : tests check_936d43f730bf_17 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《长沙市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24be88718da
原文节选
第十八条（节选）　未实行物业化管理的居民区，其环境卫生、绿化维护、公共设施管理等事务由区人民政府组织逐步实行物业化管理。
组织实施主体
-/
def check_936d43f730bf_18 : Rule := ⟨"未实行物业化管理的居民区，其环境卫生、绿化维护、公共设施管理等事务", "区人民政府", .organize, "组织逐步实行物业化管理", false, false⟩
theorem rule_936d43f730bf_18 (e : Evidence) :
    review check_936d43f730bf_18 e = .missing ↔ gap check_936d43f730bf_18 e :=
  gap_iff check_936d43f730bf_18 e
example : tests check_936d43f730bf_18 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《长沙市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2965a67b85
原文节选
第二十九条（节选）　已委托物业服务企业的，由物业服务企业负责；
办理管理主体
-/
def check_d1bb891ad64f_29 : Rule := ⟨"已委托物业服务企业的，", "物业服务企业", .administer, "负责", false, false⟩
theorem rule_d1bb891ad64f_29 (e : Evidence) :
    review check_d1bb891ad64f_29 e = .missing ↔ gap check_d1bb891ad64f_29 e :=
  gap_iff check_d1bb891ad64f_29 e
example : tests check_d1bb891ad64f_29 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《长沙市大围山区域生态和人文资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a44da2074fd1
原文节选
第四十七条（节选）　补偿对象的认定和补偿标准、程序由浏阳市人民政府规定。
制定编制主体
-/
def check_23dc8af0ed94_47 : Rule := ⟨"补偿对象的认定和补偿标准、程序", "浏阳市人民政府", .prepare, "规定", false, false⟩
theorem rule_23dc8af0ed94_47 (e : Evidence) :
    review check_23dc8af0ed94_47 e = .missing ↔ gap check_23dc8af0ed94_47 e :=
  gap_iff check_23dc8af0ed94_47 e
example : tests check_23dc8af0ed94_47 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《长沙市征地补偿安置若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199855afd01998f8c58031650
原文节选
第八条（节选）　征收农用地的土地补偿费、安置补助费的具体实施细则，由市人民政府依法制定。
制定编制主体
-/
def check_c5d8a3f74220_8 : Rule := ⟨"征收农用地的土地补偿费、安置补助费的具体实施细则，", "市人民政府", .prepare, "制定", true, false⟩
theorem rule_c5d8a3f74220_8 (e : Evidence) :
    review check_c5d8a3f74220_8 e = .missing ↔ gap check_c5d8a3f74220_8 e :=
  gap_iff check_c5d8a3f74220_8 e
example : tests check_c5d8a3f74220_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《长沙市征地补偿安置若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199855afd01998f8c58031650
原文节选
第九条（节选）　征收农村村民住宅补偿补助面积的确定办法，由市人民政府依法制定。
制定编制主体
-/
def check_c5d8a3f74220_9 : Rule := ⟨"征收农村村民住宅补偿补助面积的确定办法，", "市人民政府", .prepare, "制定", true, false⟩
theorem rule_c5d8a3f74220_9 (e : Evidence) :
    review check_c5d8a3f74220_9 e = .missing ↔ gap check_c5d8a3f74220_9 e :=
  gap_iff check_c5d8a3f74220_9 e
example : tests check_c5d8a3f74220_9 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《长沙市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858635c7791a26
原文节选
第八条（节选）　水资源保护、节约用水专业规划由市、区、县（市）水行政主管部门编制，
制定编制主体
-/
def check_93c037c72ffe_8 : Rule := ⟨"水资源保护、节约用水专业规划", "市、区、县（市）水行政主管部门", .prepare, "编制", false, false⟩
theorem rule_93c037c72ffe_8 (e : Evidence) :
    review check_93c037c72ffe_8 e = .missing ↔ gap check_93c037c72ffe_8 e :=
  gap_iff check_93c037c72ffe_8 e
example : tests check_93c037c72ffe_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《长沙市湘江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447eb8a5f55
原文节选
第三十八条（节选）　湘江长沙综合枢纽坝址前的漂浮物和污染水环境的水葫芦等水生植物，由湘江长沙综合枢纽管理单位负责打捞。
办理管理主体
-/
def check_4f541893adba_38 : Rule := ⟨"湘江长沙综合枢纽坝址前的漂浮物和污染水环境的水葫芦等水生植物，", "湘江长沙综合枢纽管理单位", .administer, "负责打捞", false, false⟩
theorem rule_4f541893adba_38 (e : Evidence) :
    review check_4f541893adba_38 e = .missing ↔ gap check_4f541893adba_38 e :=
  gap_iff check_4f541893adba_38 e
example : tests check_4f541893adba_38 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《长沙市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f0c256d1d
原文节选
第八条（节选）　具体办法由市人民政府另行规定。
制定编制主体
-/
def check_9a13eacbc090_8 : Rule := ⟨"具体办法", "市人民政府", .prepare, "规定", false, true⟩
theorem rule_9a13eacbc090_8 (e : Evidence) :
    review check_9a13eacbc090_8 e = .missing ↔ gap check_9a13eacbc090_8 e :=
  gap_iff check_9a13eacbc090_8 e
example : tests check_9a13eacbc090_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《长沙市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f0c256d1d
原文节选
第六十一条（节选）　相关企业和公共机构在食品加工、饮食服务、单位供餐等活动中产生的食物残渣、食品加工废料和废弃食用油脂等生活垃圾的管理，由市人民政府另行规定。
制定编制主体
-/
def check_9a13eacbc090_61 : Rule := ⟨"相关企业和公共机构在食品加工、饮食服务、单位供餐等活动中产生的食物残渣、食品加工废料和废弃食用油脂等生活垃圾的管理，", "市人民政府", .prepare, "规定", false, true⟩
theorem rule_9a13eacbc090_61 (e : Evidence) :
    review check_9a13eacbc090_61 e = .missing ↔ gap check_9a13eacbc090_61 e :=
  gap_iff check_9a13eacbc090_61 e
example : tests check_9a13eacbc090_61 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《长沙市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef24be87715b3
原文节选
第五条（节选）　轨道交通建设单位、运营单位由市人民政府依法确定。
决定审批主体
-/
def check_22e2bec29548_5 : Rule := ⟨"轨道交通建设单位、运营单位", "市人民政府", .decide, "确定", true, false⟩
theorem rule_22e2bec29548_5 (e : Evidence) :
    review check_22e2bec29548_5 e = .missing ↔ gap check_22e2bec29548_5 e :=
  gap_iff check_22e2bec29548_5 e
example : tests check_22e2bec29548_5 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《长沙市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef24be87715b3
原文节选
第十四条（节选）　具体办法由市人民政府另行规定。
制定编制主体
-/
def check_22e2bec29548_14 : Rule := ⟨"具体办法", "市人民政府", .prepare, "规定", false, true⟩
theorem rule_22e2bec29548_14 (e : Evidence) :
    review check_22e2bec29548_14 e = .missing ↔ gap check_22e2bec29548_14 e :=
  gap_iff check_22e2bec29548_14 e
example : tests check_22e2bec29548_14 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《长沙市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef24be87715b3
原文节选
第十七条（节选）　市人民政府设立轨道交通发展专项资金，由市财政部门负责归集统筹和监督管理，
办理管理主体
-/
def check_22e2bec29548_17 : Rule := ⟨"市人民政府设立轨道交通发展专项资金，", "市财政部门", .administer, "负责归集统筹和监督管理", false, false⟩
theorem rule_22e2bec29548_17 (e : Evidence) :
    review check_22e2bec29548_17 e = .missing ↔ gap check_22e2bec29548_17 e :=
  gap_iff check_22e2bec29548_17 e
example : tests check_22e2bec29548_17 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《长沙市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef24be87715b3
原文节选
第三十九条（节选）　轨道交通指引导向和安全警示标志由轨道交通运营单位提出设置方案，
制定编制主体
-/
def check_22e2bec29548_39 : Rule := ⟨"轨道交通指引导向和安全警示标志", "轨道交通运营单位", .prepare, "提出设置方案", false, false⟩
theorem rule_22e2bec29548_39 (e : Evidence) :
    review check_22e2bec29548_39 e = .missing ↔ gap check_22e2bec29548_39 e :=
  gap_iff check_22e2bec29548_39 e
example : tests check_22e2bec29548_39 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
