import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《襄阳古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a39a0df5ad3
原文节选
第二十六条（节选）　入地改造确有困难的管线附属设施建设，应当采取隐蔽装饰措施，确保与古城风貌相协调。
明示途径核对
-/
def check_afa446c5bbe6_26 : Rule := ⟨"入地改造确有困难的管线附属设施建设，", .means, "采取", "隐蔽装饰措施", "确保与古城风貌相协调"⟩
theorem rule_afa446c5bbe6_26 (e : Evidence) :
    review check_afa446c5bbe6_26 e = .met ↔ fulfilled check_afa446c5bbe6_26 e :=
  met_iff check_afa446c5bbe6_26 e
example : tests check_afa446c5bbe6_26 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《襄阳古城墙保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd2c5a3e33
原文节选
第十六条（节选）　修复部分应当与原城墙风貌相协调，
协调关系核对
-/
def check_7613adcc27f1_16 : Rule := ⟨"修复部分", .relation, "与", "原城墙风貌", "相协调"⟩
theorem rule_7613adcc27f1_16 (e : Evidence) :
    review check_7613adcc27f1_16 e = .met ↔ fulfilled check_7613adcc27f1_16 e :=
  met_iff check_7613adcc27f1_16 e
example : tests check_7613adcc27f1_16 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《襄阳市城市生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a394fc24dcd
原文节选
第十五条（节选）　在装饰装修过程中产生的建筑垃圾，应当按照建筑垃圾的相关规定处理，
遵照依据核对
-/
def check_c79171b821f6_15 : Rule := ⟨"在装饰装修过程中产生的建筑垃圾，", .source, "按照", "建筑垃圾的相关规定", "处理"⟩
theorem rule_c79171b821f6_15 (e : Evidence) :
    review check_c79171b821f6_15 e = .met ↔ fulfilled check_c79171b821f6_15 e :=
  met_iff check_c79171b821f6_15 e
example : tests check_c79171b821f6_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《襄阳市城市生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a394fc24dcd
原文节选
第二十四条（节选）　分类收集的生活垃圾应当按照有关规定和技术标准分类处理。
遵照依据核对
-/
def check_c79171b821f6_24 : Rule := ⟨"分类收集的生活垃圾", .source, "按照", "有关规定和技术标准分类", "处理"⟩
theorem rule_c79171b821f6_24 (e : Evidence) :
    review check_c79171b821f6_24 e = .met ↔ fulfilled check_c79171b821f6_24 e :=
  met_iff check_c79171b821f6_24 e
example : tests check_c79171b821f6_24 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《襄阳市汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc7f703d7d
原文节选
第三十条（节选）　市、县（市、区）人民政府应当根据水环境保护的实际需要，
遵照依据核对
-/
def check_2abe3c5e78cf_30 : Rule := ⟨"市、县（市、区）人民政府", .source, "根据", "水环境", "保护的实际需要"⟩
theorem rule_2abe3c5e78cf_30 (e : Evidence) :
    review check_2abe3c5e78cf_30 e = .met ↔ fulfilled check_2abe3c5e78cf_30 e :=
  met_iff check_2abe3c5e78cf_30 e
example : tests check_2abe3c5e78cf_30 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《襄阳市汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc7f703d7d
原文节选
第三十一条（节选）　市、县（市、区）人民政府林业主管部门应当采取必要措施，保护天然湿地，
明示途径核对
-/
def check_2abe3c5e78cf_31 : Rule := ⟨"市、县（市、区）人民政府林业主管部门", .means, "采取", "必要措施", "保护天然湿地"⟩
theorem rule_2abe3c5e78cf_31 (e : Evidence) :
    review check_2abe3c5e78cf_31 e = .met ↔ fulfilled check_2abe3c5e78cf_31 e :=
  met_iff check_2abe3c5e78cf_31 e
example : tests check_2abe3c5e78cf_31 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《襄阳市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a3914044dc5
原文节选
第九条（节选）　县级以上人民政府编制本行政区域的水生态环境保护规划，应当与沮漳河流域水生态环境保护规划相衔接。
衔接关系核对
-/
def check_44290cc1c61a_9 : Rule := ⟨"县级以上人民政府编制本行政区域的水生态环境保护规划，", .relation, "与", "沮漳河流域水生态环境保护规划", "相衔接"⟩
theorem rule_44290cc1c61a_9 (e : Evidence) :
    review check_44290cc1c61a_9 e = .met ↔ fulfilled check_44290cc1c61a_9 e :=
  met_iff check_44290cc1c61a_9 e
example : tests check_44290cc1c61a_9 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《襄阳市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01774cd0c5770026
原文节选
第十四条（节选）　电动自行车号牌应当按照规定安装，
遵照依据核对
-/
def check_21b60e3b6c96_14 : Rule := ⟨"电动自行车号牌", .source, "按照", "规定", "安装"⟩
theorem rule_21b60e3b6c96_14 (e : Evidence) :
    review check_21b60e3b6c96_14 e = .met ↔ fulfilled check_21b60e3b6c96_14 e :=
  met_iff check_21b60e3b6c96_14 e
example : tests check_21b60e3b6c96_14 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《襄阳市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01774cd0c5770026
原文节选
第十八条（节选）　市人民政府应当根据城市管理需要，规范挡风衣（被、袄）等配置使用事宜。
遵照依据核对
-/
def check_21b60e3b6c96_18 : Rule := ⟨"市人民政府", .source, "根据", "城市管理需要", "规范挡风衣（被、袄）等配置使用事宜"⟩
theorem rule_21b60e3b6c96_18 (e : Evidence) :
    review check_21b60e3b6c96_18 e = .met ↔ fulfilled check_21b60e3b6c96_18 e :=
  met_iff check_21b60e3b6c96_18 e
example : tests check_21b60e3b6c96_18 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
