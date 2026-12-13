import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《山东省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d128b610cf
原文节选
第二十九条（节选）　人民法院在登记立案前应当进行诉讼风险告知，引导当事人选择适宜的纠纷化解途径；对当事人符合法律规定条件的起诉，应当予以登记立案，及时审理，依法作出裁判。
义务和义务分句分别核对
-/
def check_9c7edd3960be_29 : Rule :=
  ⟨⟨"人民法院在登记立案前", .duty, "进行诉讼风险告知，引导当事人选择适宜的纠纷化解途径"⟩, ⟨"对当事人符合法律规定条件的起诉，", .duty, "予以登记立案，及时审理，依法作出裁判"⟩⟩
theorem rule_9c7edd3960be_29 (a b : Evidence) :
    verified check_9c7edd3960be_29.first a (review check_9c7edd3960be_29 a b).1 ∧
    verified check_9c7edd3960be_29.second b (review check_9c7edd3960be_29 a b).2 :=
  verified_pair check_9c7edd3960be_29 a b
example : tests check_9c7edd3960be_29 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《山东省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db937733e69ec
原文节选
第九条（节选）　下属委员会成员可以由居民委员会成员兼任；也可以由居民委员会提名的其他居民，经居民会议或者居民代表会议表决通过。
选项和选项分句分别核对
-/
def check_4af06e34dada_9 : Rule :=
  ⟨⟨"下属委员会成员", .option, "由居民委员会成员兼任"⟩, ⟨"也", .option, "由居民委员会提名的其他居民，经居民会议或者居民代表会议表决通过"⟩⟩
theorem rule_4af06e34dada_9 (a b : Evidence) :
    verified check_4af06e34dada_9.first a (review check_4af06e34dada_9 a b).1 ∧
    verified check_4af06e34dada_9.second b (review check_4af06e34dada_9 a b).2 :=
  verified_pair check_4af06e34dada_9 a b
example : tests check_4af06e34dada_9 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《山东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826542a68da
原文节选
第三十二条（节选）　评标委员会应当按照招标文件确定的评标方法和标准，以公平、公正、科学、择优的原则，对投标文件进行评审和比较；设有标底的，应当参考标底。
义务和义务分句分别核对
-/
def check_6abcebca8cd5_32 : Rule :=
  ⟨⟨"评标委员会", .duty, "按照招标文件确定的评标方法和标准，以公平、公正、科学、择优的原则，对投标文件进行评审和比较"⟩, ⟨"设有标底的，", .duty, "参考标底"⟩⟩
theorem rule_6abcebca8cd5_32 (a b : Evidence) :
    verified check_6abcebca8cd5_32.first a (review check_6abcebca8cd5_32 a b).1 ∧
    verified check_6abcebca8cd5_32.second b (review check_6abcebca8cd5_32 a b).2 :=
  verified_pair check_6abcebca8cd5_32 a b
example : tests check_6abcebca8cd5_32 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《山东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db93ceb357e2c
原文节选
第九条（节选）　下属委员会成员可以由村民委员会成员兼任；也可以由村民委员会提名的其他村民，经村民会议或者村民代表会议表决通过后担任。
选项和选项分句分别核对
-/
def check_6b19ac689f38_9 : Rule :=
  ⟨⟨"下属委员会成员", .option, "由村民委员会成员兼任"⟩, ⟨"也", .option, "由村民委员会提名的其他村民，经村民会议或者村民代表会议表决通过后担任"⟩⟩
theorem rule_6b19ac689f38_9 (a b : Evidence) :
    verified check_6b19ac689f38_9.first a (review check_6b19ac689f38_9 a b).1 ∧
    verified check_6b19ac689f38_9.second b (review check_6b19ac689f38_9 a b).2 :=
  verified_pair check_6b19ac689f38_9 a b
example : tests check_6b19ac689f38_9 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《山东省循环经济条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c954530a34
原文节选
第二十四条（节选）　企业应当加大科研开发力度，对生产过程中产生的赤泥、尾矿、冶炼渣、煤矸石等工业废物以及余压、余热进行综合利用；不具备综合利用条件的，应当提供给具备条件的生产经营者进行综合利用或者无害化处理。
义务和义务分句分别核对
-/
def check_9a5819594652_24 : Rule :=
  ⟨⟨"企业", .duty, "加大科研开发力度，对生产过程中产生的赤泥、尾矿、冶炼渣、煤矸石等工业废物以及余压、余热进行综合利用"⟩, ⟨"不具备综合利用条件的，", .duty, "提供给具备条件的生产经营者进行综合利用或者无害化处理"⟩⟩
theorem rule_9a5819594652_24 (a b : Evidence) :
    verified check_9a5819594652_24.first a (review check_9a5819594652_24 a b).1 ∧
    verified check_9a5819594652_24.second b (review check_9a5819594652_24 a b).2 :=
  verified_pair check_9a5819594652_24 a b
example : tests check_9a5819594652_24 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《山东省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174248bdb067048
原文节选
第十四条（节选）　建筑节能技术的持有者和相关产品的生产者可以根据自愿原则，向设区的市住房城乡建设主管部门申请建筑节能技术与产品认定；未经认定的，不得作为建筑节能技术与产品宣传推广。
选项和禁令分句分别核对
-/
def check_0962f592862f_14 : Rule :=
  ⟨⟨"建筑节能技术的持有者和相关产品的生产者", .option, "根据自愿原则，向设区的市住房城乡建设主管部门申请建筑节能技术与产品认定"⟩, ⟨"未经认定的，", .ban, "作为建筑节能技术与产品宣传推广"⟩⟩
theorem rule_0962f592862f_14 (a b : Evidence) :
    verified check_0962f592862f_14.first a (review check_0962f592862f_14 a b).1 ∧
    verified check_0962f592862f_14.second b (review check_0962f592862f_14 a b).2 :=
  verified_pair check_0962f592862f_14 a b
example : tests check_0962f592862f_14 =
    [.chosen, .prohibitedSeen, .chosen, .notSeen, .unused, .prohibitedSeen, .unused, .notSeen, .outside, .prohibitedSeen,
     .unused, .outside, .pending, .prohibitedSeen, .unused, .pending] := by rfl

/- 《山东省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c79d430877
原文节选
第十条（节选）　县级以上人民政府文化主管部门和其他有关部门进行非物质文化遗产调查，应当妥善保存相关实物和资料，并予以记录、建档；其他有关部门应当在调查结束后六十日内，将实物图片、资料复制件汇交同级文化主管部门。
义务和义务分句分别核对
-/
def check_362e5db5185c_10 : Rule :=
  ⟨⟨"县级以上人民政府文化主管部门和其他有关部门进行非物质文化遗产调查，", .duty, "妥善保存相关实物和资料，并予以记录、建档"⟩, ⟨"其他有关部门", .duty, "在调查结束后六十日内，将实物图片、资料复制件汇交同级文化主管部门"⟩⟩
theorem rule_362e5db5185c_10 (a b : Evidence) :
    verified check_362e5db5185c_10.first a (review check_362e5db5185c_10 a b).1 ∧
    verified check_362e5db5185c_10.second b (review check_362e5db5185c_10 a b).2 :=
  verified_pair check_362e5db5185c_10 a b
example : tests check_362e5db5185c_10 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
